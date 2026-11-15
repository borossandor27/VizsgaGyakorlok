import styled from 'styled-components';
import { useNavigate } from 'react-router-dom';

const StartDiv = styled.div`
  height: 100%; /* Teljes nézetablak magasság */
  width: 100%; /* Teljes nézetablak szélesség */
  margin: 0 auto; /* Középre igazítás */
  background-image: url(img/real-estate-agent.png);
  background-size: cover;
  background-position: center;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: flex-start;
`;

const DivButtons = styled.div`
  display: flex;
  flex-direction: row;
  justify-content: space-around;
  align-items: center;
  width: 100%;   /* A szülő szélességét veszi át */
  position: absolute;   /* Vagy 'fixed', ha mindig a képernyő aljához akarod igazítani */
  bottom: 15vh;   /* 20vh távolság a szülőelem aljától */
  left: 0;
  `;


const Button = styled.button`
  width: 35vw;
  padding: 10px 40px;
  border-radius: 5px;
  background-color: none;
  background-color: #0d6efd;
  color: white;
  font-size: 1.2em;
  font-weight: bold;
  cursor: pointer;
  margin: 10px;
`;
export function Home() {
  // A navigate az oldal újratöltése nélkül vált útvonalat (window.location.href helyett)
  const navigate = useNavigate();
  return (
    <>
      <StartDiv id='start'>
      <h1>Á.L.B. Ingatlanügynökség</h1>
        <DivButtons>
          <Button onClick={() => navigate('/offers')}>Nézze meg kínálatunkat!</Button>
          <Button onClick={() => navigate('/newad')}>Hirdessen nálunk!</Button>
        </DivButtons>
      </StartDiv>
    </>
  );
}

export default Home;