import spaceship;
namespace util;

fn is_outside(spaceship: spaceship::Spaceship, ss: vec2<i32> ) -> bool{
    
    if spaceship.pos.x + spaceship.radius > ss.x {return true;}
    if spaceship.pos.x - spaceship.radius < 0 {return true;}
    if spaceship.pos.y + spaceship.radius > ss.y {return true;}
    if spaceship.pos.y - spaceship.radius < 0 {return true;}
    false
}

fn is_outside_mouse(spaceship: vec2<i32>, ss: vec2<i32> ) -> bool{
    if spaceship.x + 10 > ss.x {true}
    if spaceship.x - 10 < 0 {true}
    if spaceship.y + 10 > ss.y {true}
    if spaceship.y - 10 < 0 {true}
    false
}

fn wrap(spaceship : spaceship::Spaceship&, ss: vec2<i32>)
{
    if spaceship.pos.x + spaceship.radius > ss.x {spaceship.pos.x = spaceship.radius;}
    if spaceship.pos.x - spaceship.radius < 0 {spaceship.pos.x = (ss.x as i16) - spaceship.radius;}
    if spaceship.pos.y + spaceship.radius > ss.y {spaceship.pos.y = spaceship.radius;}
    if spaceship.pos.y - spaceship.radius < 0 {spaceship.pos.y = (ss.y as i16)- spaceship.radius;}
}