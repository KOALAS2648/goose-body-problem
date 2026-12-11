import vec;
import ui;
import planet;
import math;
namespace spaceship;
struct Spaceship
{
    pos: vec2<i16>,
    let radius:i16,
    vel_vec: vec2<f64> = vec2<f64>{0,0},
    let mass: i32 = 100,
    let color: ui::Color
}

// force = G * (spaceshipMass * planetMass) / distance**2

fn calculate_dis(change : Spaceship&, other: planet::Planet) -> f64
{
    let diffx:f64 = other.pos.x - change.pos.x;
    let diffy: f64 = change.pos.y - other.pos.y;
    let dissqrd: f64 = (diffx*diffx) + (diffy*diffy);
    dissqrd
}
fn calculate_force(change : Spaceship&, other: planet::Planet, gravconst: f32) -> f64
{
    
    let massCalc = change.mass * other.mass;
    let distance:f64 = calculate_dis(change, other);
    //print("force calculated");
    gravconst * (massCalc / distance)
}

fn move(change : Spaceship&, other: planet::Planet, gravconst: f32)
{
    let diffx:f64 = other.pos.x - change.pos.x;
    let diffy: f64 = change.pos.y - other.pos.y;
    let angle:f64 = atan2(diffy, diffx);
    let force:f64 = calculate_force(change, other, gravconst);
    //print("force being applied : ", force);
    change.vel_vec.x -= force * cos(angle);
    change.vel_vec.y += force * sin(angle);
    //print("force calculation : ", force * cos(angle));
    change.pos.x -= change.vel_vec.x as i16 ;
    change.pos.y -= change.vel_vec.y as i16;
    //print("changed in x by ", change.vel_vec.x as u16 );
    
}