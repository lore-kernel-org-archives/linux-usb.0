Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646817;
	b=HVFBe73AHKFGMb3gwW2iJeeTqnK5BpGtoeV3z3khhaGDQK5LFSavVrk4rAPp1dROPFSA
	 q76B0W90qUXa5IB5qPeVEu/xa2sEHmESQPYgQTURliFnfL0F4WueLwMy3QEWUhaOEOKAW
	 vpLvps0SdCl0ISfHjEqvvvc3PiUwlv5VMlzmyBKitCa187JiBYI8DGT2rPppY10ct/iCc
	 imQGmC3ioMfGKNs10yXRWJOf8FmEyHMajV6fa9DflvMTtzpgjmPEV3Dwx6iz7redKSsKV
	 ybT0tNbzgwjkcdFrv6xaJhSIA5c5OFTIOTsfyul98pD2XBaoLDIlLstLc13BB2gmaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646817;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2ZnTftB8XLuXywdWewE7ZM3pFe9bbKA3/aYE/EB9+aA=;
	b=BT+7hx3QCzlHiaNosRZDO9PtnZ0V4ydmGWZ3Y77RYfHgQMnGYHQ0F9B9hz+JboGlD/K5
	 pqTfdaElOHljt+wCwRkXywhZjSqjCiTEt7/yYMyIXa2pBjxuaFmMj/Su7JgpXY7ELeeF5
	 1kCDbNYcQFkMlsRaxuMAUgbo3SoF92cxz7iQxMt7nLOb5HOEy5FPGVkAUSjoqVhy8GaZi
	 aZBEKCQtCGSTWw3dg/uLUnGwcthrYGGY6iqXpX4sFnsXskEn+l/Qm4KncxVvVmE74nV48
	 h4fr6M/+MoRg0UrDNy2J/KEWHkmeaRggxDGy31M20zcX3SlazO1pgkYVTsy6JDNDeug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D95606A336
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D95606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57489477aabso3334883b6e.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ZnTftB8XLuXywdWewE7ZM3pFe9bbKA3/aYE/EB9+aA=;
        b=IgROQSbFBW1BWCuJSK+eL0abruQtZgZ6tzCUdvXAxM/8IvYNhO+qn4Jna5Q0f5dcQK
         80Z0/UTXsAfa1Cs68iXUwizTNU/ifGnpGCMRw36m5QsfLGCIg5ZRpto8JNUx5IPp+2Hf
         LocHrjyIgDpx9QTYYZCGvDPndYeGO+BCgkK7aJZMOvPNn/g4XPfGkeIEAboImHHND1YC
         695FmrdvYCiHKkORkDU2qmNaSMA9wb7L/oIfaufb6OHeWgBTwM4OzoM5CoJTXl3a8FzQ
         JpAITANPIEBpzW2/NY9kWnFJzlC4fXtIOoOcTGUTo2FOINWoao0WSgvTzGEtp73YErme
         kJ1g==
X-Forwarded-Encrypted: i=1; AL+hErHq15IaOWRGmAX+NMHQFALijpA6mLYEYxRDGbRJ6TfapbyRZHpMpY2ol8bq6OxkfjAo+1Z2rkIqKvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ysg/Kk1dlwW6Jby3LN2kWIew/L48Vh5kQ3pbgJJmJRfFQi2Ly
	9bTdPysvZvAgxvAGeBJQ0G7PfpQO6j7RxvRUW/mduRxtSApKh7HmdkM5FIac0az5B3aW0KGvWa/
	f+1mBnFdnwMSEj6ny6pM24MH0FnRZHIMAjHyFPRq2LPWM7HJl8xzu/Y7qdsM=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1907:b0:4d6:92f4:d684 with SMTP id
 5614622812f47-57f20905d7emr9824404b6e.63.1796646816378; Mon, 07 Dec 2026
 04:33:36 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a7a0.fe9f304b.d2479.019e.GAE@google.com>
Subject: [syzbot] Monthly usb report (Dec 2026)
From: syzbot <syzbot+listd609c51e75fd0af02849@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello usb maintainers/developers,

This is a 31-day syzbot report for the usb subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/usb

During the period, 5 new issues were detected and 2 were fixed.
In total, 92 issues are still open and 491 have already been fixed.
There are also 31 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  7758    Yes   WARNING in usb_free_urb
                   https://syzkaller.appspot.com/bug?extid=b466336413a1fba398a5
<2>  5058    Yes   WARNING in usb_ep_enable
                   https://syzkaller.appspot.com/bug?extid=7b70c4a6021fd49c4151
<3>  3092    Yes   WARNING in as102_dvb_dmx_start_feed
                   https://syzkaller.appspot.com/bug?extid=3825a6102073c418fe41
<4>  2715    Yes   KASAN: slab-use-after-free Read in v4l2_open
                   https://syzkaller.appspot.com/bug?extid=1a7507a194fff09e5c44
<5>  754     Yes   KASAN: global-out-of-bounds Read in usb_copy_descriptors
                   https://syzkaller.appspot.com/bug?extid=debc5c305403f180c01c
<6>  682     Yes   WARNING in ttusb_dec_send_command
                   https://syzkaller.appspot.com/bug?extid=ac9880be0b0b1a5f54d6
<7>  452     Yes   INFO: task hung in get_bMaxPacketSize0
                   https://syzkaller.appspot.com/bug?extid=f7ac46d91cf13b4591a4
<8>  214     Yes   INFO: trying to register non-static key in as102_stream_ctrl
                   https://syzkaller.appspot.com/bug?extid=2a3de29133b40e8f69f3
<9>  182     Yes   INFO: trying to register non-static key in as102_dvb_dmx_start_feed
                   https://syzkaller.appspot.com/bug?extid=3f395d8da879a58fb019
<10> 106     Yes   INFO: task hung in kernfs_add_one
                   https://syzkaller.appspot.com/bug?extid=e4804edf2708e8b7d2a5

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
