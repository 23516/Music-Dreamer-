package com.xiaoyu.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @description: 该歌单里下的歌曲
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ListSong {
    private Integer id;
    private Integer songId;
    private Integer songListId;
}
