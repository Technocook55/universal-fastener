// Universal Fastener Generator 1.0.0
// OpenSCAD + MakerWorld PMM; only dependency is BOSL2. Units are mm.
include <BOSL2/std.scad>
include <BOSL2/threading.scad>

/* [Part Selection] */
part_type="bolt"; // [bolt,nut,washer,bolt_nut_set,bolt_nut_washer_set,kit,knob,t_track_bolt,spoilboard_bolt,fixture_stud]

/* [Thread Standard] */
thread_system="metric"; // [metric,imperial]
// Metric: M2,M2.5,M3,M4,M5,M6,M8,M10,M12,M14,M16,M18,M20,M24,M30
// Imperial: #2,#4,#6,#8,#10,#12,1/4,5/16,3/8,7/16,1/2,5/8,3/4,1
size="M8";
thread_series="coarse"; // [coarse,fine,custom]
custom_pitch=0; // [0:0.05:10]
custom_tpi=0; // [0:1:100]
thread_direction="right"; // [right,left]
left_hand=false; // Compatibility with Phase A presets
thread_length=40; // [0:1:300]

/* [Print Fit] */
auto_clearance=true;
clearance_override=0.30; // [0:0.01:1.5]
elephant_foot_relief=0.15; // [0:0.05:0.8]
lead_in_turns=1.5; // [0:0.25:4]

/* [Bolt] */
bolt_length=40; // [2:1:300]
head_type="hex"; // [hex,socket,button,flat,rod,setscrew,carriage,flange]
head_size_mode="standard"; // [standard,custom]
custom_head_width=16; // [2:0.5:80]
custom_head_height=6; // [1:0.5:40]
head_chamfer=0.6; // [0:0.1:5]
head_radius=1.5; // [0:0.25:10]
socket_size_override=0; // [0:0.25:20]

/* [Nut] */
nut_type="hex"; // [hex,jam,square,wing,flange,coupling]
nut_thickness_override=0; // [0:0.5:100]
wing_nut_style="classic"; // [classic,heavy,large]

/* [Washer] */
washer_type="flat"; // [flat,fender,square,lock]
washer_od_override=0; // [0:0.5:150]
washer_id_override=0; // [0:0.1:80]
washer_thickness_override=0; // [0:0.1:20]

/* [Knob] */
knob_type="star"; // [star,thumb,wing]
knob_thread="female"; // [female,male]
knob_diameter=32; // [10:1:100]
knob_height=14; // [5:1:50]
knob_lobes=6; // [3:1:12]
knob_stud_length=20; // [3:1:100]

/* [CNC Fixtures] */
t_track_head_width=18; // [5:0.5:60]
t_track_head_depth=11; // [5:0.5:40]
t_track_head_height=4; // [2:0.5:15]
fixture_thread_length=15; // [3:1:100]

/* [Kit and Quantity] */
quantity=1; // [1:1:100]
kit_bolt_quantity=4; // [0:1:50]
kit_nut_quantity=4; // [0:1:50]
kit_washer_quantity=4; // [0:1:50]
layout_gap=6; // [1:1:30]

/* [Quality] */
quality_mode="standard"; // [draft,standard,fine,custom]
quality=64; // [20:4:160]

/* [Hidden] */
EPSILON=0.01;
UF_INCH=25.4;

// name, diameter, coarse pitch, fine pitch, head AF, head height,
// nut AF, nut height, washer OD, washer thickness
METRIC_SPECS=[
 ["M2",2,.40,.25,4,1.4,4,1.6,5,.3], ["M2.5",2.5,.45,.35,5,1.7,5,2,6,.5],
 ["M3",3,.50,.35,5.5,2,5.5,2.4,7,.5], ["M4",4,.70,.50,7,2.8,7,3.2,9,.8],
 ["M5",5,.80,.50,8,3.5,8,4,10,1], ["M6",6,1,.75,10,4,10,5,12,1.6],
 ["M8",8,1.25,1,13,5.3,13,6.5,16,1.6], ["M10",10,1.5,1.25,17,6.4,17,8,20,2],
 ["M12",12,1.75,1.5,19,7.5,19,10,24,2.5], ["M14",14,2,1.5,22,8.8,22,11,28,2.5],
 ["M16",16,2,1.5,24,10,24,13,30,3], ["M18",18,2.5,2,27,11.5,27,15,34,3],
 ["M20",20,2.5,2,30,12.5,30,16,37,3], ["M24",24,3,2,36,15,36,19,44,4],
 ["M30",30,3.5,2,46,18.7,46,24,56,4]
];

// Imperial rows contain UNC and UNF pitches converted from TPI.
IMPERIAL_SPECS=[
 ["#2",.086*UF_INCH,UF_INCH/56,UF_INCH/64,.1875*UF_INCH,.066*UF_INCH,.1875*UF_INCH,.066*UF_INCH,.250*UF_INCH,.032*UF_INCH],
 ["#4",.112*UF_INCH,UF_INCH/40,UF_INCH/48,.250*UF_INCH,.086*UF_INCH,.250*UF_INCH,.098*UF_INCH,.312*UF_INCH,.040*UF_INCH],
 ["#6",.138*UF_INCH,UF_INCH/32,UF_INCH/40,.3125*UF_INCH,.093*UF_INCH,.3125*UF_INCH,.114*UF_INCH,.375*UF_INCH,.049*UF_INCH],
 ["#8",.164*UF_INCH,UF_INCH/32,UF_INCH/36,.3125*UF_INCH,.110*UF_INCH,.3125*UF_INCH,.130*UF_INCH,.375*UF_INCH,.049*UF_INCH],
 ["#10",.190*UF_INCH,UF_INCH/24,UF_INCH/32,.375*UF_INCH,.120*UF_INCH,.375*UF_INCH,.130*UF_INCH,.438*UF_INCH,.049*UF_INCH],
 ["#12",.216*UF_INCH,UF_INCH/24,UF_INCH/28,.4375*UF_INCH,.155*UF_INCH,.4375*UF_INCH,.161*UF_INCH,.500*UF_INCH,.065*UF_INCH],
 ["1/4",.250*UF_INCH,UF_INCH/20,UF_INCH/28,.4375*UF_INCH,.163*UF_INCH,.4375*UF_INCH,.219*UF_INCH,.625*UF_INCH,.065*UF_INCH],
 ["5/16",.3125*UF_INCH,UF_INCH/18,UF_INCH/24,.500*UF_INCH,.211*UF_INCH,.500*UF_INCH,.258*UF_INCH,.688*UF_INCH,.065*UF_INCH],
 ["3/8",.375*UF_INCH,UF_INCH/16,UF_INCH/24,.5625*UF_INCH,.243*UF_INCH,.5625*UF_INCH,.328*UF_INCH,.812*UF_INCH,.065*UF_INCH],
 ["7/16",.4375*UF_INCH,UF_INCH/14,UF_INCH/20,.6875*UF_INCH,.291*UF_INCH,.6875*UF_INCH,.365*UF_INCH,.922*UF_INCH,.083*UF_INCH],
 ["1/2",.500*UF_INCH,UF_INCH/13,UF_INCH/20,.750*UF_INCH,.323*UF_INCH,.750*UF_INCH,.438*UF_INCH,1.062*UF_INCH,.109*UF_INCH],
 ["5/8",.625*UF_INCH,UF_INCH/11,UF_INCH/18,.9375*UF_INCH,.403*UF_INCH,.9375*UF_INCH,.547*UF_INCH,1.312*UF_INCH,.134*UF_INCH],
 ["3/4",.750*UF_INCH,UF_INCH/10,UF_INCH/16,1.125*UF_INCH,.483*UF_INCH,1.125*UF_INCH,.641*UF_INCH,1.469*UF_INCH,.134*UF_INCH],
 ["1",1*UF_INCH,UF_INCH/8,UF_INCH/12,1.5*UF_INCH,.627*UF_INCH,1.5*UF_INCH,.859*UF_INCH,2*UF_INCH,.165*UF_INCH]
];

function find_spec(table,name,i=0)=i>=len(table)?undef:table[i][0]==name?table[i]:find_spec(table,name,i+1);
function selected_spec(system,name)=system=="metric"?find_spec(METRIC_SPECS,name):system=="imperial"?find_spec(IMPERIAL_SPECS,name):undef;
function clamped(v,low,high)=min(max(v,low),high);
function hex_circumdiameter(af)=af/cos(30);
function square_circumdiameter(af)=af/cos(45);
function automatic_clearance(d)=d<=3?.20:d<=5?.25:d<=8?.35:d<=12?.40:.45;
function resolved_pitch(spec,series,system,p,tpi)=series=="custom"&&p>0?p:series=="custom"&&system=="imperial"&&tpi>0?UF_INCH/tpi:series=="fine"?spec[3]:spec[2];
function head_stack_height(type,h,d)=type=="carriage"?h+d*.45:h;
function contains(value,values)=len([for(v=values) if(v==value) 1])>0;

_selected_spec=selected_spec(thread_system,size);
_spec=is_undef(_selected_spec)?METRIC_SPECS[0]:_selected_spec;
_diameter=_spec[1];
_pitch=resolved_pitch(_spec,thread_series,thread_system,custom_pitch,custom_tpi);
_standard_head_width=_spec[4]; _standard_head_height=_spec[5];
_nut_width=_spec[6]; _standard_nut_height=_spec[7];
_standard_washer_od=_spec[8]; _standard_washer_thickness=_spec[9];
_head_width=head_size_mode=="custom"?custom_head_width:_standard_head_width;
_head_height=head_size_mode=="custom"?custom_head_height:_standard_head_height;
_nut_height=nut_thickness_override>0?nut_thickness_override:_standard_nut_height;
_clearance=auto_clearance?automatic_clearance(_diameter):clearance_override;
_washer_od=washer_od_override>0?washer_od_override:washer_type=="fender"?_standard_washer_od*1.5:_standard_washer_od;
_washer_id=washer_id_override>0?washer_id_override:_diameter+_clearance;
_washer_thickness=washer_thickness_override>0?washer_thickness_override:washer_type=="lock"?_standard_washer_thickness*1.4:_standard_washer_thickness;
_left_handed=left_hand||thread_direction=="left";
_fn=quality_mode=="draft"?24:quality_mode=="standard"?48:quality_mode=="fine"?80:quality;
_socket_af=socket_size_override>0?socket_size_override:max(_diameter*.55,1.5);

module external_thread(diameter=_diameter,length=bolt_length,pitch=_pitch,handed=_left_handed,lead_turns=lead_in_turns){
 assert(diameter>0&&length>0&&pitch>0,"Thread dimensions must be positive.");
 core_d=max(diameter-1.3*pitch,diameter*.4);
 union(){
  threaded_rod(d=diameter,l=length,pitch=pitch,left_handed=handed,lead_in=clamped(lead_turns*pitch,0,length/2),blunt_start=true,anchor=BOTTOM,$fn=_fn);
  cylinder(d=core_d,h=length,$fn=_fn);
 }
}

module internal_thread_mask(diameter=_diameter,length=_nut_height,pitch=_pitch,handed=_left_handed,clearance=_clearance){
 assert(clearance>=0,"Thread clearance cannot be negative.");
 threaded_rod(d=diameter,l=length,pitch=pitch,internal=true,left_handed=handed,lead_in=clamped(lead_in_turns*pitch,0,length/2),blunt_start=true,anchor=BOTTOM,$slop=clearance/4,$fn=_fn);
}

module faceted_prism(af,height,sides=6,bevel=0,relief=0){
 outer=sides==4?square_circumdiameter(af):hex_circumdiameter(af);
 b=clamped(bevel,0,height/3); r=clamped(relief,0,min(height/3,af/5));
 lower=max(outer-2*r,outer*.6); upper=max(outer-2*b,outer*.6);
 union(){
  if(r>0)cylinder(d1=lower,d2=outer,h=r+EPSILON,$fn=sides);
  translate([0,0,max(r-EPSILON,0)])cylinder(d=outer,h=max(height-r-b+2*EPSILON,EPSILON),$fn=sides);
  if(b>0)translate([0,0,height-b-EPSILON])cylinder(d1=outer,d2=upper,h=b+EPSILON,$fn=sides);
 }
}

module relieved_cylinder(diameter,height,lower_relief=elephant_foot_relief,top_bevel=0){
 r=clamped(lower_relief,0,min(height/3,diameter/5)); b=clamped(top_bevel,0,min(height/3,diameter/5));
 union(){
  if(r>0)cylinder(d1=diameter-2*r,d2=diameter,h=r+EPSILON,$fn=_fn);
  translate([0,0,max(r-EPSILON,0)])cylinder(d=diameter,h=max(height-r-b+2*EPSILON,EPSILON),$fn=_fn);
  if(b>0)translate([0,0,height-b-EPSILON])cylinder(d1=diameter,d2=diameter-2*b,h=b+EPSILON,$fn=_fn);
 }
}

module socket_mask(af,depth){cylinder(d=hex_circumdiameter(af),h=depth,$fn=6);}
module dome(diameter,height,radius=head_radius){
 curve=clamped(radius>0?radius:height*.55,height*.2,height*.8);
 union(){
  intersection(){
   cylinder(d=diameter,h=curve+EPSILON,$fn=_fn);
   translate([0,0,curve])scale([1,1,max(3*curve/diameter,.1)])sphere(d=diameter,$fn=_fn);
  }
  translate([0,0,curve-EPSILON])cylinder(d=diameter,h=height-curve+EPSILON,$fn=_fn);
 }
}

module make_head(type=head_type,diameter=_diameter,width=_head_width,height=_head_height,socket_af=_socket_af){
 drive_depth=min(max(height*.45,socket_af*.35),height*.75);
 difference(){
  union(){
   if(type=="hex")faceted_prism(width,height,6,head_chamfer,elephant_foot_relief);
   else if(type=="socket")relieved_cylinder(max(width,diameter*1.5),height,elephant_foot_relief,head_chamfer);
   else if(type=="button")dome(max(width,diameter*1.8),max(height,diameter*.45),head_radius);
   else if(type=="flat")cylinder(d1=max(width,diameter*2),d2=diameter,h=max(height,diameter*.45),$fn=_fn);
   else if(type=="carriage"){dome(max(width,diameter*2),height,head_radius);translate([0,0,height-EPSILON])faceted_prism(diameter*.82,diameter*.45,4,0,0);}
   else if(type=="flange"){relieved_cylinder(max(width*1.35,diameter*2),max(height*.25,1),elephant_foot_relief,0);faceted_prism(width,height,6,head_chamfer,0);}
  }
  if(type=="socket"||type=="button")translate([0,0,-EPSILON])socket_mask(socket_af,drive_depth+EPSILON);
  if(type=="flat")translate([0,0,-EPSILON])socket_mask(socket_af,drive_depth+EPSILON);
 }
}

module make_threaded_rod(diameter=_diameter,length=bolt_length,pitch=_pitch,handed=_left_handed){external_thread(diameter,length,pitch,handed);}
module make_set_screw(diameter=_diameter,length=bolt_length,pitch=_pitch,handed=_left_handed){
 depth=min(max(_socket_af*.6,pitch*2),length*.45);
 difference(){external_thread(diameter,length,pitch,handed);translate([0,0,length-depth+EPSILON])socket_mask(_socket_af,depth+EPSILON);}
}

module make_bolt(diameter=_diameter,length=bolt_length,pitch=_pitch,head=head_type,handed=_left_handed,threaded_length=thread_length){
 assert(length>0,"Bolt length must be positive.");
 if(head=="rod")make_threaded_rod(diameter,length,pitch,handed);
 else if(head=="setscrew")make_set_screw(diameter,length,pitch,handed);
 else{
  actual=threaded_length<=0?length:clamped(threaded_length,pitch,length); shank=length-actual; stack=head_stack_height(head,_head_height,diameter);
  union(){
   make_head(head,diameter,_head_width,_head_height,_socket_af);
   translate([0,0,stack-EPSILON]){
    if(shank>EPSILON)cylinder(d=diameter,h=shank+2*EPSILON,$fn=_fn);
    translate([0,0,shank])external_thread(diameter,actual+EPSILON,pitch,handed);
   }
  }
 }
}

module wing_blank(width,height,style=wing_nut_style){
 reach=style=="large"?width*1.15:style=="heavy"?width*.95:width*.82; wing_r=style=="heavy"?max(height*.42,width*.18):max(height*.32,width*.14); hub_r=width*.42;
 linear_extrude(height=height)union(){circle(r=hub_r,$fn=_fn);for(side=[-1,1])hull(){translate([side*hub_r*.55,0])circle(r=wing_r,$fn=32);translate([side*reach,0])scale([.72,1.25])circle(r=wing_r,$fn=32);}}
}

module nut_blank(type,width,height){
 if(type=="square")faceted_prism(width,height,4,head_chamfer/2,elephant_foot_relief);
 else if(type=="wing")wing_blank(width,height,wing_nut_style);
 else if(type=="flange")union(){relieved_cylinder(max(width*1.35,_diameter*2),max(height*.25,1),elephant_foot_relief,0);faceted_prism(width,height,6,head_chamfer/2,0);}
 else faceted_prism(width,height,6,head_chamfer/2,elephant_foot_relief);
}

module make_nut(type=nut_type,diameter=_diameter,pitch=_pitch,width=_nut_width,height=_nut_height,handed=_left_handed,clearance=_clearance){
 actual=type=="jam"?height*.6:type=="coupling"?height*3:height;
 difference(){nut_blank(type,width,actual);translate([0,0,-EPSILON])internal_thread_mask(diameter,actual+2*EPSILON,pitch,handed,clearance);}
}

module ring_blank(od,id,thickness){difference(){relieved_cylinder(od,thickness,elephant_foot_relief,0);translate([0,0,-EPSILON])cylinder(d=id,h=thickness+2*EPSILON,$fn=_fn);}}
module make_washer(type=washer_type,outside_diameter=_washer_od,inside_diameter=_washer_id,thickness=_washer_thickness){
 assert(outside_diameter>inside_diameter,"Washer OD must exceed washer ID.");
 if(type=="square")difference(){translate([-outside_diameter/2,-outside_diameter/2,0])cube([outside_diameter,outside_diameter,thickness]);translate([0,0,-EPSILON])cylinder(d=inside_diameter,h=thickness+2*EPSILON,$fn=_fn);}
 else if(type=="lock")
  difference(){
   ring_blank(outside_diameter,inside_diameter,thickness);
   translate([0,-max(thickness*.6,.4)/2,-EPSILON])cube([outside_diameter,max(thickness*.6,.4),thickness+2*EPSILON]);
  }
 else ring_blank(outside_diameter,inside_diameter,thickness);
}

module star_blank(diameter,height,lobes){linear_extrude(height=height)union(){circle(r=diameter*.25,$fn=_fn);for(i=[0:lobes-1])rotate(i*360/lobes)translate([diameter*.36,0])circle(r=diameter*.16,$fn=32);}}
module thumb_blank(diameter,height){union(){relieved_cylinder(diameter,height,elephant_foot_relief,head_chamfer/2);for(i=[0:11])rotate([0,0,i*30])translate([diameter/2-EPSILON,-diameter*.035,height*.12])cube([diameter*.045,diameter*.07,height*.76]);}}
module knob_blank(type,diameter,height){if(type=="star")star_blank(diameter,height,knob_lobes);else if(type=="wing")wing_blank(diameter*.55,height,wing_nut_style);else thumb_blank(diameter,height);}
module make_knob(type=knob_type,thread_mode=knob_thread){
 if(thread_mode=="female")difference(){knob_blank(type,knob_diameter,knob_height);translate([0,0,-EPSILON])internal_thread_mask(_diameter,knob_height+2*EPSILON,_pitch,_left_handed,_clearance);}
 else union(){knob_blank(type,knob_diameter,knob_height);translate([0,0,knob_height-EPSILON])external_thread(_diameter,knob_stud_length+EPSILON,_pitch,_left_handed);}
}

module make_t_track_bolt(){union(){translate([-t_track_head_width/2,-t_track_head_depth/2,0])cube([t_track_head_width,t_track_head_depth,t_track_head_height]);translate([0,0,t_track_head_height-EPSILON])cylinder(d=_diameter*.85,h=max(_diameter*.35,1)+EPSILON,$fn=_fn);translate([0,0,t_track_head_height+max(_diameter*.35,1)-2*EPSILON])external_thread(_diameter,bolt_length+EPSILON,_pitch,_left_handed);}}
module make_spoilboard_bolt(){make_bolt(_diameter,bolt_length,_pitch,"flat",_left_handed,thread_length);}
module make_fixture_stud(){
 end_len=clamped(fixture_thread_length,_pitch,bolt_length/2); middle=max(bolt_length-2*end_len,0);
 union(){external_thread(_diameter,end_len+EPSILON,_pitch,_left_handed);if(middle>0)translate([0,0,end_len-EPSILON])cylinder(d=_diameter,h=middle+2*EPSILON,$fn=_fn);translate([0,0,end_len+middle-EPSILON])external_thread(_diameter,end_len+EPSILON,_pitch,_left_handed);}
}

function bolt_span()=head_type=="carriage"||head_type=="button"||head_type=="flat"?max(_head_width,_diameter*2):head_type=="flange"?max(_head_width*1.35,_diameter*2):max(_head_width,_diameter);
function nut_span()=nut_type=="wing"?_nut_width*2.3:nut_type=="flange"?_nut_width*1.35:_nut_width;
module make_fastener_set(include_washer=false){nx=bolt_span()/2+layout_gap+nut_span()/2;wx=nx+nut_span()/2+layout_gap+_washer_od/2;make_bolt();translate([nx,0,0])make_nut();if(include_washer)translate([wx,0,0])make_washer();}
module make_kit(){
 step=max(bolt_span(),nut_span(),_washer_od)+layout_gap;
 if(kit_bolt_quantity>0)for(i=[0:kit_bolt_quantity-1])translate([i*step,0,0])make_bolt();
 if(kit_nut_quantity>0)for(i=[0:kit_nut_quantity-1])translate([i*step,step,0])make_nut();
 if(kit_washer_quantity>0)for(i=[0:kit_washer_quantity-1])translate([i*step,step*2,0])make_washer();
}

module generate_single(){
 if(part_type=="bolt")make_bolt(); else if(part_type=="nut")make_nut(); else if(part_type=="washer")make_washer();
 else if(part_type=="bolt_nut_set")make_fastener_set(false); else if(part_type=="bolt_nut_washer_set")make_fastener_set(true);
 else if(part_type=="kit")make_kit(); else if(part_type=="knob")make_knob(); else if(part_type=="t_track_bolt")make_t_track_bolt();
 else if(part_type=="spoilboard_bolt")make_spoilboard_bolt(); else if(part_type=="fixture_stud")make_fixture_stud();
}
function part_footprint()=part_type=="knob"?knob_diameter*2:part_type=="bolt_nut_set"?bolt_span()+nut_span()+layout_gap*2:part_type=="bolt_nut_washer_set"?bolt_span()+nut_span()+_washer_od+layout_gap*3:part_type=="kit"?max(max(kit_bolt_quantity,kit_nut_quantity,kit_washer_quantity),3)*(max(bolt_span(),nut_span(),_washer_od)+layout_gap):max(bolt_span(),nut_span(),_washer_od,t_track_head_width);

module validate_configuration(){
 assert(!is_undef(_selected_spec),str("Size '",size,"' is invalid for ",thread_system,"."));
 assert(contains(part_type,["bolt","nut","washer","bolt_nut_set","bolt_nut_washer_set","kit","knob","t_track_bolt","spoilboard_bolt","fixture_stud"]),str("Unknown part type: ",part_type));
 assert(contains(head_type,["hex","socket","button","flat","rod","setscrew","carriage","flange"]),str("Unknown head type: ",head_type));
 assert(contains(nut_type,["hex","jam","square","wing","flange","coupling"]),str("Unknown nut type: ",nut_type));
 assert(contains(washer_type,["flat","fender","square","lock"]),str("Unknown washer type: ",washer_type));
 assert(contains(knob_type,["star","thumb","wing"]),str("Unknown knob type: ",knob_type));
 assert(contains(knob_thread,["female","male"]),str("Unknown knob thread mode: ",knob_thread));
 assert(_pitch>0&&_clearance>=0,"Pitch must be positive and clearance nonnegative.");
 assert(thread_series!="custom"||custom_pitch>0||(thread_system=="imperial"&&custom_tpi>0),"Custom series requires custom_pitch or custom_tpi.");
 assert(_washer_od>_washer_id,"Resolved washer OD must exceed ID.");
 assert(part_type!="kit"||kit_bolt_quantity+kit_nut_quantity+kit_washer_quantity>0,"A kit must contain at least one part.");
 children();
}
module generate_part(){validate_configuration(){cols=ceil(sqrt(quantity));spacing=part_footprint()+layout_gap;for(i=[0:quantity-1])translate([(i%cols)*spacing,floor(i/cols)*spacing,0])generate_single();}}

echo(str("Universal Fastener 1.0 | ",thread_system," ",size," ",thread_series," | pitch=",_pitch," mm | clearance=",_clearance," mm | ",_left_handed?"left-hand":"right-hand"," | ",part_type));
generate_part();
