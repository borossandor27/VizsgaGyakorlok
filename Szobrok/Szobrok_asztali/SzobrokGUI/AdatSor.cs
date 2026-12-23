using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace SzobrokGUI
{
    internal class AdatSor
    {
        public string Szobor { get; set; } = string.Empty;
        public string Alkotó { get; set; } = string.Empty;

        public string Település { get; set; } = string.Empty;

        // A kép linkje nem jelenik meg a táblázatban
        [Browsable(false)]
        public string KepUrl { get; set; } = string.Empty;

        public AdatSor(string szobor, string alkoto, string telepules, string kepUrl)
        {
            Szobor = szobor;
            Alkotó = alkoto;
            Település = telepules;
            KepUrl = kepUrl;
        }
    }
}
