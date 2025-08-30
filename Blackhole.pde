class Blackhole {
  float mass;
  PVector position;
  float rs;

  Blackhole(PVector pos, float m) {
    mass = m;
    position = pos;
    rs = 2*G*mass/(c*c);
  }

  public void show() {
    fill(0);
    noStroke();
    ellipse(position.x, position.y, rs, rs);

    noFill();
    stroke(100, 100);
    strokeWeight(64);
    ellipse(position.x, position.y, rs*3+32, rs*3+32);
    strokeWeight(32);
    ellipse(position.x, position.y, rs*1.5+16, rs*1.5+16);
  }
  
  public void pull(Photon p) {
    PVector force = PVector.sub(position,p.pos);
    float r = force.mag();
    float fg = G * mass/(r*r);
    force.setMag(fg);
    p.vel.add(force);
    p.vel.setMag(c);
  }
}
