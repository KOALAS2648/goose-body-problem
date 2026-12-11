import math;
import vec;
import spaceship;
import planet;
import gfx;
import ui;
import os;
import utils;
fn main()
{
    let argv = args();
    var debug_flag:bool;
    if argv.len > 1{debug_flag = argv[1] == "--debug" ||  argv[1] =="-d" ;} else {debug_flag = false;}
    
    var ship1 = spaceship::Spaceship{pos:vec2<i16>{x:150,y:300}, radius:50, vel_vec: vec2<f64>{1, 12}, color:ui::Color{255, 43, 54, 255}};
    //var ship2 = spaceship::Spaceship{pos:vec2<i16>{x:150,y:300}, radius:50, vel_vec: vec2<f64>{1, 0}, color:ui::Color{255, 43, 54, 255}};

    let planet = planet::Planet{pos:vec2<i16>{x:400,y:400}, radius:100, color:ui::Color{255, 255, 0, 255}};
    let seconed = planet::Planet {pos:vec2<i16>{10,9}, radius:10, color:ui::Color {0,0,0,255}};
    var planet_list: planet::Planet[>..] = [planet, seconed];
    var spaceship_list: spaceship::Spaceship[>..] = [ship1] ;
    gfx::open("planets flying", 800, 800);
    let ctx = ui::create(16.0);
    let dimensions: vec2<i32> = gfx::screen_size();
    var counter: u16 = 0;
    var temp: spaceship::Spaceship;
    const GRAVITY: f32 = 100;
    let target_fps: f64 = 60;
    let frame_time: f64 = 1.0 / target_fps;
    var frame_number:u64 = 0;
    var previous_time: f64 = gfx::time();
    var start_mouse_pos: vec2<f32> = gfx::mouse_pos();
    var end_mouse_pos: vec2<f32> = gfx::mouse_pos();
    var mouse_down_flag:bool = false;
    while gfx::frame()
    {
        if ui::wants_mouse(ctx)
        {
            if gfx::mouse_down(gfx::MOUSE_LEFT)
            {
                start_mouse_pos = gfx::mouse_pos();
                mouse_down_flag =true;

            }
            if gfx::mouse_released(gfx::MOUSE_LEFT) {
                
                mouse_down_flag = false;
                //end_mouse_pos = gfx::mouse_pos();
                create_spaceship(start_mouse_pos, gfx::mouse_pos(), spaceship_list);
            }
            
            /*if gfx::mouse_pressed(gfx::MOUSE_LEFT) && !mouse_down_flag{
                mouse_down_flag = true;
                print("down");
                start_mouse_pos = gfx::mouse_pos();
            }
            if gfx::mouse_released(gfx::MOUSE_LEFT) && mouse_down_flag{
                print("mouse realeased");
                mouse_down_flag = false;
            }*/
        }
        let current_time = gfx::time();
        let delta = current_time - previous_time;

        if delta < frame_time {
            continue;
        }
        frame_number++;
        if debug_flag {print("-------------------------NEW FRAME--------------", frame_number); 
            print("---------game events----------");
            for event in gfx::events() {
                print(event.kind);
            }
            print("---------------------------------");
        } // all the logic will happen after this loop
        
        
        previous_time = current_time;
        gfx::set_title("hello");
        ui::input_from_gfx(ctx);
        
        
        if ui::begin( // also does ui::input_begin
            ctx,
            "Circle",
            ui::rect(0, 0, dimensions.x, dimensions.y), ui::WINDOW_NO_SCROLLBAR
        ) {
            // Draw a red circle
            for p in planet_list{ // display all the planets
                ui::fill_circle(
                ctx,
                ui::rect((p.pos.x-p.radius/2), (p.pos.y-p.radius/2), p.radius, 1),
                p.color 
            );
            }
            
            if spaceship_list.len > 0 {
                draw_spaceships(ctx, spaceship_list, planet, GRAVITY, gfx::screen_size());
                if debug_flag{
                    print("spaceship x : ", spaceship_list[counter].pos.x);
                    print("spaceship y : ", spaceship_list[counter].pos.y);
                    print("spaceship force : ", spaceship_list[counter].vel_vec);
                }
            }
            
            
        } // end of ui begin statement

        
        
        ui::end(ctx);
        gfx::begin_screen(float4 { 0.1, 0.1, 0.1, 1.0 });
        gfx::end_pass();
        ui::render(ctx);
    }
    ui::destroy(ctx);
    gfx::close();

}

fn draw_spaceships(ctx: ui::Context, spaceship_list : spaceship::Spaceship[>..]&, planet : planet::Planet, grav: f32, ss : vec2<i32>) 
{
    var counter:u16 = 0;
    var temp: spaceship::Spaceship;
    var list_len:i64 = spaceship_list.len;
    while counter != list_len // display all the spaceships on the screen 
            {
                if counter > list_len {break;}
                temp = spaceship_list[counter];
                util::wrap(temp, ss);
                ui::fill_circle(
                ctx,
                ui::rect(temp.pos.x-temp.radius/2 , temp.pos.y-temp.radius/2, temp.radius, 1),
                temp.color
                );
                // move spaceship
                spaceship::move(temp, planet, grav);
                //if util::is_outside(temp, ss) {print("left")}
                spaceship_list[counter] = temp;
                counter++;
            } 
}

fn create_spaceship(start_mouse_pos: vec2<f32>, end_mouse_pos: vec2<f32>, spaceship_list : spaceship::Spaceship[>..]&)
{
    let diffx: f32 = end_mouse_pos.x - start_mouse_pos.x;
    let diffy: f32 =  end_mouse_pos.y -start_mouse_pos.y;
    //print("end mouse x: ", end_mouse_pos.x, "start mouse x : ", start_mouse_pos.y, " diffrence : ", diffx);
    
    let force: vec2<f64> = vec2<f64> {diffx*3, diffy*3};
    let f : spaceship::Spaceship = spaceship::Spaceship{pos:vec2<i16>{x:start_mouse_pos.x as i16, y:start_mouse_pos.y as i16 }, radius:10, vel_vec:force, color:ui::Color{255,0,0,255}};
    spaceship_list.push(f);
}