using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using MySql.Data.MySqlClient;

namespace SzobrokGUI
{
    public partial class Form1 : Form
    {
        MySqlConnection conn;
        MySqlCommand cmd;
        BindingList<AdatSor> szobrok = new BindingList<AdatSor>();

        public Form1()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            dataGridView1.DataSource = null;
            szobrok.Clear();
            string sql = "SELECT szobor.szemely As Szobor, alkoto.nev AS \"Alkotó\", szobor.hely AS \"Település\", szobor.kep_url FROM `szobor` JOIN kapcsolat ON szobor.id = kapcsolat.szoborid JOIN alkoto ON kapcsolat.alkotoid = alkoto.id WHERE 1;";
            cmd = new MySqlCommand(sql, conn);
            cmd.CommandText = sql;
            try
            {
                conn.Open();
                using (MySqlDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        szobrok.Add(new AdatSor(dr.GetString("Szobor"), dr.GetString("Alkotó"), dr.GetString("Település"), dr["kep_url"].ToString()));
                    }
                }

            }
            catch (MySqlException ex)
            {
                MessageBox.Show(ex.Message);
                return;
            }
            finally
            {
                conn.Close();
            }
            dataGridView1.DataSource = szobrok;
            button1.Enabled = false; // a betöltés után a gomb nem lehet elérhető
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            MySqlConnectionStringBuilder builder = new MySqlConnectionStringBuilder();
            builder.Server = "localhost";
            builder.UserID = "root";
            builder.Password = "";
            builder.Database = "szobrok";

            conn = new MySqlConnection(builder.ConnectionString);
            pictureBox1.SizeMode = PictureBoxSizeMode.Zoom;
            dataGridView1.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dataGridView1.MultiSelect = false;
            dataGridView1.SelectionChanged += dataGridView1_SelectionChanged;
        }

        private void dataGridView1_SelectionChanged(object sender, EventArgs e)
        {
            AdatSor kivalasztott = dataGridView1.CurrentRow?.DataBoundItem as AdatSor;
            if (kivalasztott == null)
            {
                return;
            }
            label1.Text = $"Szobor helye: {kivalasztott.Település}";
            KepMegjelenites(kivalasztott);
        }

        private void KepMegjelenites(AdatSor szobor)
        {
            pictureBox1.CancelAsync(); // az előző kép letöltése már nem kell
            pictureBox1.Image = null;

            string kep = szobor.KepUrl;
            if (kep.StartsWith("/"))
            {
                // A webes alkalmazással feltöltött képeket a backend szolgálja ki
                kep = "http://localhost:3333" + kep;
            }
            else if (kep == string.Empty)
            {
                // Ha nincs link az adatbázisban, akkor az img mappában keressük a képet
                kep = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "img", KepFajlNev(szobor.Szobor));
                if (!File.Exists(kep))
                {
                    return;
                }
            }
            pictureBox1.LoadAsync(kep);
        }

        // A személy nevéből kisbetűs, ékezet, szóköz és kötőjel nélküli fájlnevet készít
        private static string KepFajlNev(string szemely)
        {
            IEnumerable<char> betuk = szemely.ToLower()
                .Normalize(NormalizationForm.FormD)
                .Where(c => char.IsLetterOrDigit(c));
            return string.Concat(betuk) + ".jpg";
        }
    }
}
