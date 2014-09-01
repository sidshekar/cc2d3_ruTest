//
//  GamePlayScene.m
//  cc2d3_ruTest
//
//  Created by siddharth shekar on 8/31/14.
//  Copyright (c) 2014 siddharth shekar. All rights reserved.
//

#import "GamePlayScene.h"
#import "CustomSprite.h"
#import "SpnningSprite.h"

@implementation GamePlayScene

{
    CGPoint pointsArray[20];
    CCSprite* monster2;
}



+(GamePlayScene*) scene{

    return [[self alloc]init];
}


-(id)init{

    self = [super init];
    if(!self) return (Nil);
    
    //[self setMultipleTouchEnabled:true];
    //[self setUserInteractionEnabled:true];
    
    _images = [[NSMutableArray alloc]init];
    
    
    CCSprite* bg = [[CCSprite alloc]initWithImageNamed:@"bg3-hd.jpg"];
    bg.position = ccp(self.contentSize.width/2, self.contentSize.height/2);
    [self addChild:bg];
    
    CustomSprite* hero = [[CustomSprite alloc]initWithImage:@"Hero-hd.png" Position:ccp(self.contentSize.width * 0.5, self.contentSize.height * 0.5)];
    [self addChild:hero];
    
    CustomSprite* monster = [[CustomSprite alloc]initWithImage:@"monster-hd.png" Position:ccp(self.contentSize.width * 0.5, self.contentSize.height * 0.25)];
    [self addChild:monster];
        
    monster2 = [[CCSprite alloc]initWithImageNamed:@"monster.png"];
    monster2.positionType = CCPositionTypeNormalized;
    monster2.position = ccp(0.5, 0.75);
    [self addChild:monster2];
    
    
    SpnningSprite* spinSprite = [[SpnningSprite alloc]initWithImage:@"Hero-hd.png"
                                                     Position:ccp(self.contentSize.width * 0.25, self.contentSize.height * 0.25)
                                                             Radiud: 100.0f];
    
    [self addChild:spinSprite];
    
    
    [_images addObject:hero];
    [_images addObject:monster];
    
    return self;
}

-(void)update:(CCTime)delta{


    for(CustomSprite* sprite in _images){
    
        //CCLOG(@"name: %@, position(%f, %f)",sprite.name, sprite.position.x, sprite.position.y);
    }
}


-(void)touchBegan:(UITouch *)touch withEvent:(UIEvent *)event{

    CGPoint location = [touch locationInNode:self];

    //CCLOG(@"images coint: %lu", (unsigned long)_images.count);
    
    for(int i=0; i < _images.count; i++){
    
        CustomSprite* sprite = (CustomSprite*)[_images objectAtIndex:i];
        
        //CCLOG(@"image position, %d", i);
        
        if(CGRectContainsPoint(sprite.boundingBox, location)){
            CCLOG(@"sprite name %@",sprite.name);
        }
    }
    
    
    if(CGRectContainsPoint(monster2.boundingBox, location)){
    
        CCLOG(@"monster2");
    }
    
    //CCLOG(@"location: x:%f, y:%f",location.x,location.y);
}

-(void)touchMoved:(UITouch *)touch withEvent:(UIEvent *)event{


}

@end
