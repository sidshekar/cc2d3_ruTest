//
//  SpnningSprite.m
//  cc2d3_ruTest
//
//  Created by siddharth shekar on 9/1/14.
//  Copyright (c) 2014 siddharth shekar. All rights reserved.
//

#import "SpnningSprite.h"

@implementation SpnningSprite

-(id)initWithImage:(NSString *)Filename Position:(CGPoint)pos Radiud:(float)radius{

    self = [super initWithImage:Filename Position:pos];
    
    _radius = radius;
    _totalTime = 0.0f;
    _startPos = pos;
    
    
    
    return self;
}

-(void)update:(CCTime)delta{
    
    _totalTime+= delta;
    
    float xpos = _startPos.x + _radius * cos(_totalTime);
    float ypos = _startPos.y + _radius * sin(_totalTime);
    
    
    self.position = ccp(xpos, ypos);
}

@end
