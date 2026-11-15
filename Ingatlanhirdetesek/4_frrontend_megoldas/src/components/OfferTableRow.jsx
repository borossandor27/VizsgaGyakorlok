import styled from "styled-components";

const MyTableData = styled.td`
    padding: 10px;
    border: 1px solid #dee2e6;
    min-height: 200px;
`;

const MyImage = styled.img`
  width: auto;
  height: 200px;
  object-fit: cover;
  border-radius: 5px;
`;

const OfferTableRow = ({ offer }) => {
    return (
      <tr>
        <MyTableData>{offer.kategoria}</MyTableData>
        <MyTableData>{offer.leiras}</MyTableData>
        <MyTableData>{new Date(offer.hirdetesDatuma).toLocaleDateString()}</MyTableData>
        <MyTableData>{offer.tehermentes === "true" ? "✔️" : "❌"}</MyTableData>
        <MyTableData>
          <MyImage src={offer.kepUrl} alt="Ingatlan" width={"auto"} height={"220px"} />
        </MyTableData>
        <MyTableData>{offer.ar.toLocaleString()} Ft</MyTableData>
      </tr>
    );
  };
  
  export default OfferTableRow;
  