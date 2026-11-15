import * as db from '../services/database.js'
import { useEffect, useState } from 'react'
import CardFruit from '../components/CardFruit'

const Home = () => {
  const [gyumolcsok, setGyumolcsok] = useState([])
  const [hiba, setHiba] = useState('')

  useEffect(() => {
    db.getAllGyumolcs()
      .then(setGyumolcsok)
      .catch((error) => setHiba(error.message))
  }, [])

  return (
    <>
      <h1>Gyümölcsök</h1>
      {hiba && <p>{hiba}</p>}
      <p>Üdvözöljük a gyümölcsök világában!</p>
      <div style={{ display: 'flex', flexWrap: 'wrap', alignContent: 'space-between' }}>
        {gyumolcsok.map(gyumolcs => (
          <CardFruit fruit={gyumolcs} key={gyumolcs.gyumolcsid} />
        ))}
      </div>
    </>
  )
}

export default Home