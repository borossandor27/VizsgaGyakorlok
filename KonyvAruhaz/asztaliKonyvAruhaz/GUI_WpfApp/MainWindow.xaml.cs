using Microsoft.Win32;
using System;
using System.Collections.ObjectModel;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Windows;
using System.Windows.Media.Imaging;

namespace GUI_WpfApp
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        const string adatFajl = "konyvek.csv";
        const int legkisebbEv = 1900;
        const int legkisebbAr = 100;
        const int legnagyobbAr = 100000;

        // Az ObservableCollection miatt az új könyv azonnal megjelenik a listában
        readonly ObservableCollection<Konyv> konyvek = new ObservableCollection<Konyv>();
        readonly OpenFileDialog boritokepValaszto = new OpenFileDialog();

        public MainWindow()
        {
            InitializeComponent();
        }

        private void Window_Loaded(object sender, RoutedEventArgs e)
        {
            boritokepValaszto.InitialDirectory = Environment.GetFolderPath(Environment.SpecialFolder.MyPictures);
            boritokepValaszto.Filter = "Képfájlok (*.jpg;*.jpeg;*.png;*.bmp)|*.jpg;*.jpeg;*.png;*.bmp|Minden fájl (*.*)|*.*";

            listBox_Konyvek.ItemsSource = konyvek;
            try
            {
                Beolvasas();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hiba a beolvasáskor: " + ex.Message);
                button_Save.IsEnabled = false;
            }
            UrlapAlaphelyzet();
        }

        private void Beolvasas()
        {
            foreach (string sor in File.ReadAllLines(adatFajl).Skip(1))
            {
                if (sor.Trim() != string.Empty)
                {
                    konyvek.Add(new Konyv(sor));
                }
            }
        }

        private int KovetkezoId()
        {
            return konyvek.Count == 0 ? 1 : konyvek.Max(a => a.konyv_id) + 1;
        }

        private void UrlapAlaphelyzet()
        {
            textBox_Id.Text = KovetkezoId().ToString();
            textBox_Szerzo.Clear();
            textBox_Cim.Clear();
            textBox_Kiado.Clear();
            textBox_KiadasEve.Text = DateTime.Now.Year.ToString();
            textBox_ISBN.Clear();
            textBox_Leiras.Clear();
            textBox_Ar.Text = legkisebbAr.ToString();
            checkBox_Keszleten.IsChecked = false;
            textBox_Boritokep.Clear();
            image_Borito.Source = null;
            textBox_Szerzo.Focus();
        }

        private void button_Boritokep_Click(object sender, RoutedEventArgs e)
        {
            if (boritokepValaszto.ShowDialog() != true)
            {
                return;
            }
            try
            {
                BitmapImage kep = new BitmapImage();
                kep.BeginInit();
                kep.CacheOption = BitmapCacheOption.OnLoad; // a fájl betöltés után ne maradjon zárolva
                kep.UriSource = new Uri(boritokepValaszto.FileName);
                kep.EndInit();
                image_Borito.Source = kep;
                textBox_Boritokep.Text = boritokepValaszto.SafeFileName;
            }
            catch (Exception ex)
            {
                MessageBox.Show("A kép nem tölthető be: " + ex.Message);
            }
        }

        private void button_Save_Click(object sender, RoutedEventArgs e)
        {
            string hiba = Ellenorzes(out int kiadasEve, out int ar);
            if (hiba != string.Empty)
            {
                MessageBox.Show(hiba, "Hibás adat");
                return;
            }
            try
            {
                Konyv ujKonyv = new Konyv
                {
                    konyv_id = KovetkezoId(),
                    cim = textBox_Cim.Text.Trim(),
                    szerzo = textBox_Szerzo.Text.Trim(),
                    kiado = textBox_Kiado.Text.Trim(),
                    kiadas_ev = kiadasEve,
                    isbn = textBox_ISBN.Text.Trim(),
                    leiras = textBox_Leiras.Text.Trim(),
                    boritokep = textBox_Boritokep.Text.Trim(),
                    ar = ar,
                    keszleten = checkBox_Keszleten.IsChecked == true
                };

                File.AppendAllText(adatFajl, ujKonyv.ToCSV() + Environment.NewLine);
                konyvek.Add(ujKonyv);
                listBox_Konyvek.SelectedItem = ujKonyv;
                listBox_Konyvek.ScrollIntoView(ujKonyv);

                MessageBox.Show("Könyv sikeresen hozzáadva.");
                UrlapAlaphelyzet();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hiba a mentéskor: " + ex.Message);
            }
        }

        // Hibás adat esetén a hibaüzenettel, egyébként üres szöveggel tér vissza
        private string Ellenorzes(out int kiadasEve, out int ar)
        {
            bool evSzam = int.TryParse(textBox_KiadasEve.Text.Trim(), NumberStyles.None, CultureInfo.InvariantCulture, out kiadasEve);
            bool arSzam = int.TryParse(textBox_Ar.Text.Trim(), NumberStyles.None, CultureInfo.InvariantCulture, out ar);

            if (textBox_Szerzo.Text.Trim() == string.Empty || textBox_Cim.Text.Trim() == string.Empty)
            {
                return "A szerző és a cím megadása kötelező!";
            }
            if (!evSzam || kiadasEve < legkisebbEv || kiadasEve > DateTime.Now.Year)
            {
                return $"A kiadás éve {legkisebbEv} és {DateTime.Now.Year} közötti egész szám legyen!";
            }
            if (!arSzam || ar < legkisebbAr || ar > legnagyobbAr)
            {
                return $"Az ár {legkisebbAr} és {legnagyobbAr} közötti egész szám legyen!";
            }
            string[] szovegek = { textBox_Szerzo.Text, textBox_Cim.Text, textBox_Kiado.Text, textBox_ISBN.Text, textBox_Leiras.Text, textBox_Boritokep.Text };
            if (szovegek.Any(sz => sz.Contains(";")))
            {
                return "Az adatok nem tartalmazhatnak pontosvesszőt, mert az a CSV-fájl elválasztójele!";
            }
            return string.Empty;
        }
    }
}
