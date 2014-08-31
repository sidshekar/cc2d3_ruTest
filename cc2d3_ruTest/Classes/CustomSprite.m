//
//  CustomSprite.m
//  cc2d3_ruTest
//
//  Created by siddharth shekar on 8/31/14.
//  Copyright (c) 2014 siddharth shekar. All rights reserved.
//

#import "CustomSprite.h"


@implementation CustomSprite

-(id)initWithImage:(NSString *)Filename Position:(CGPoint)pos{

    self = [super initWithImageNamed:Filename];
    if(!self) return (Nil);
    
    self.userInteractionEnabled = true;
    
    //self.positionType = CCPositionTypeNormalized;
    self.position = pos;
    self.name = Filename;

    return self;
}


-(void)touchBegan:(UITouch *)touch withEvent:(UIEvent *)event{

}

-(void)touchMoved:(UITouch *)touch withEvent:(UIEvent *)event{

    CGPoint location = [touch locationInNode:self.parent];
    self.position = location;

}

@end
