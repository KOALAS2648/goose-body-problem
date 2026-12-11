import vec;
import ui;
import spaceship;
namespace planet;
struct Planet 
{
    let pos:vec2<i16>,
    let radius: i16,
    let mass: i32 = 10,
    let gravity: i32 = 5,
    let color: ui::Color
}