class Photon {
  PVector pos;
  PVector vel;
  ArrayList<PVector> history = new ArrayList();
  
  Photon(float x, float y, PVector v) {
    pos = new PVector(x, y);
    vel = v;
  }
  
  public void update() {
    history.add(pos.copy());
    PVector deltaV = vel.copy();
    deltaV.mult(dt);
    pos.add(deltaV);
  }

  public void show() {
    strokeWeight(4);
    stroke(255, 0, 0);
    point(pos.x, pos.y);
    
    stroke(255,50,0);
    strokeWeight(1);
    noFill();
    beginShape();
    for(PVector trail: history) {
      vertex(trail.x,trail.y);
    }
    endShape();
  }
}
