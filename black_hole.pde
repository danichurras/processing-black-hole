
float M = 1000;
float c = 30;
float G = 3;
float dt = 0.1;

ArrayList<Photon> particles = new ArrayList();
Blackhole bh;
void setup() {
  size(600, 400);
  ellipseMode(RADIUS);

  bh = new Blackhole(new PVector(200, 200), M);

  int start = height;
  for (int y = 0; y<start; y+=10) {
    particles.add(new Photon(width-20, y, new PVector(-c,0)));
    particles.add(new Photon(y, height-20, new PVector(0,-c)));
    particles.add(new Photon(y, 20, new PVector(0, c)));
    particles.add(new Photon(20, y, new PVector(c,0)));
  }
}


void draw() {
  background(255);
  bh.show();

  for (Photon p : particles) {
    bh.pull(p);
    
    p.update();
    p.show();
  }
}
