//
//  SpnningSprite.h
//  cc2d3_ruTest
//
//  Created by siddharth shekar on 9/1/14.
//  Copyright (c) 2014 siddharth shekar. All rights reserved.
//

#import "CustomSprite.h"

@interface SpnningSprite : CustomSprite

-(id)initWithImage:(NSString *)Filename Position:(CGPoint)pos Radiud:(float)radius;

@property (nonatomic, readwrite)float radius;
@property (nonatomic, readwrite)float totalTime;
@property (nonatomic, readwrite)CGPoint startPos;

@end
