import React from 'react'
import { UserCard } from './components/01_RequiredOptionalProps'
import { GreetA, GreetB } from './components/02_DefaultProps'
import { Pannel, RequiredChildrenPannel } from './components/03_ChildrenReactNode'
import { Badge } from './components/04_AsConst'
import { Button } from './components/05_ComponentProps'
import { Counter } from './components/06_State'
import { TypedReducer } from './components/08_TypedUseReducer'
import { UncontrolledForm } from './components/09_Uncontrolled'

function App() {
  return (
    <div>
      {/* <UserCard id='2' name='Admin' subtitle={<b>hello</b>} /> */}
      {/* <GreetA name='Rounak' shout /> */}
      {/* <GreetB name='BASAK' /> */}

      {/* <Pannel title='Pannel' children={<GreetB name='BASAK' />} /> */}

      {/* <RequiredChildrenPannel title='Hello' children={<p>children</p>} /> */}

      {/* <RequiredChildrenPannel title='Hello'>
        <Badge label='readmore' varient='secondary' />
      </RequiredChildrenPannel> */}

      {/* <Button varient='primary' onClick={() => alert('Clicked')}>Text</Button> */}
      {/* <Counter /> */}
      {/* <TypedReducer /> */}
      <UncontrolledForm />

    </div>
  )
}

export default App


