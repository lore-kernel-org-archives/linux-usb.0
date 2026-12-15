Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311232;
	b=gf77tc7rYabTWfWgFVaKvC7n+VpIsy+IZTZcRSjLqvDXXmhoLHUnKf9DEkJXDv2McQtr
	 rVCKE7nQjbai6sDPZJzqC0WF0dAYo2mf7Z7pRZoEbLzoplE0n7DGnG7spjxFlnpKlG526
	 vFmNlUgAQb0MEULntCcgCwkcKHzY153Z20EZEllwh6a9BYaboFowc17glACV7BhZE2oPo
	 ikGnWlRLvG/kwPz/eqHo8NQn89P+6tFjwKFL52yfogxqF+S2NhVqW/PBGtdkRBWlJnukB
	 y5lvX6vh5IyKG0zB0WrAZJcLWvN7Y/Cnsv/nEBrQlsjltL+ASJ50tzjQpkuUiqep0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eulZeBXVremCjAYoj5OYpKavw5jTluVy+QBNu90S6D0=;
	b=PsZM4SpL1XG8rnWlO7DpCuP/EBq7Kx+Vcr0StwLTjDSU5ZxCQM6z4W0uLgvsnCZfZsIb
	 8APR+JF6/+fgYr+sXbVDYv2lLtyDBtZ0a6eKmglvdp3Mz0EyJMSe5pMtntrW9vfk2MeUp
	 uzRfHrbfOAnUu3jyu459PGTyRx8w28i9KnQYhCTKVfOfmYjzxllzcw4hmqrPfEJRwy+GI
	 H5yJg/7P/qsBaMEI00YQelfjGZPzTlOSPiYnLNd4lQ/W/HDB456+mcyo0BwoGsIJNbsrC
	 tX9ZI2KVoUZc9qcb8mDia7AigM2nStjSaK6pGrh/5DKR93lyZ3VjLmTunZ7btNmwTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh4m0nFN;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89600606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89600606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh4m0nFN
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b586179dso131731a12.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 21:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311232; x=1797916032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eulZeBXVremCjAYoj5OYpKavw5jTluVy+QBNu90S6D0=;
        b=lh4m0nFNR9pgEdpcCnD5fwS37SBfxFx123xac7atcbpQNDfzwfbCZxTO7i/sXeTQ+b
         FoI81ruGzqgdFmXPJb2tC7C8HNsHsC9rsT0V5xllVesbiVoByyPBrWl/bNGiPpc3Z8O/
         GvMXeqrZdPtYQ5e6QGic8K19rjQB1gBwbAFYDaPrTYTWjXEJBeVwVZQBV8MIjSEQYfWa
         +KENgYvCoQ+9qYoFt1j7ao751kJg79OEpRHQXBSl1NPBCcR84odm9FobwNJ2fjXTGnee
         SsZuLYVtKwi88hu/JPxvIv6VTndjC9EYFxvgqcLWwO2CmMvZGmJmfwK9EXJ27WmJJQBz
         C1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311232; x=1797916032;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eulZeBXVremCjAYoj5OYpKavw5jTluVy+QBNu90S6D0=;
        b=2KFDdz7Ed/iTrWyHolPL0+Du9zRXK4jIwhSXw9N6k8DpdeEAUegNfA524VczTaPA33
         DSN2r75z1FbZqZY8mQ5RBb7N7/JMkFOdrX8ZXkhA5KTIphWGPFEhUj7tOz9qNxCP0vJM
         qK7hBtt4uT+yfdla87wYhJH7Gd04xiOUxtla0NMRwmTHIPrDWBoSV6naeZWOfBLw+9ZA
         u0dJHuQOC3bmf9giAjelSMO+AbneL0E340hfTvE1q4JHdpfQhKA1EqcsJtiA+4Ycj2dh
         2NNi+RfI8ZR+g3sb0i71blyW0cfAAB5PwJT3ksB0uq+95ZZwRVIuYv+LaHlVfngzKiQ1
         8yrw==
X-Forwarded-Encrypted: i=1; AL+hErFUkblodSvilR9hZMEjoYrDK5w7f/vSdhjc87WdEomz6YWApMJytcPMpnqyU0tyH5ZiZQbzzJjsHAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP88T7fla38i2/TFJtodm0eF/u1ceyImvsw2dxq47vk3laQ54Y
	l1kmk4RgBHu0MrBz1mGg3JJ6EceXZGnyu4jt4SHm9Dn2qUoshhye6SIW
X-Gm-Gg: AZFdTZfyA6CIJdW6qTJNaxY6jYjBIBSDqAbZmosEZlKt3ZUdH0W8T3LA/CpytQQ/1sf
	qOg+wxZkJSQu1YYzk9ASsCq+SO3GTqn6NQcxi3MITXArZOffKYcSCyiHe6Nk86sVhlrVc+gjHeo
	LwjHLvqQgj9TvdrpcMn7USgFIlw4RGISsXssJQXEj43NYHZZVJk00e0Ab+v1af1ETJjVb1lhcxA
	e7eisxhN/ZeJ8XWjH5NFiZyuMadQ6wOrHu+rfzKjSqz6e9WZSEamLuSUxSCd4ch9Cg4PQhkRClC
	2H4U6oHMRWqLjXqKGOKvu6ELTJu1kMWzdBtz/9X9JVXJi10ofablGpe7U/okoqNtbzrmsy25Bpj
	piN5mGwQfssaKFYQ+55YifEBmxrSSp2XNsOZh2iGa9Appya0ZCOCpF/AfG8UmGvdT89yQytZjW9
	GVeFK6QPAAkzb8J33x2EPLXP+D4rTMCpsVdF38Wt8O1WPEWS1Q6qy0UtSBYlaZSG0OKxbvbFwXT
	6Ex3vhk7f1Z02/Z/HoVO2LPd8U2GohJ53hvCxMLvQ0/OhdENeyBhYgZgEtgi5HKQp2d7gVlwqQS
	SD8NdqZ1IEu76EUUwT7xqfjWagCUSoTxvWNIvVOSYMVO0rWKIpA+4+4U5moPwFJWLLu62PzrNhD
	AYcTdICZd5r0g1JFFmikyvjZ9pkMZlnKKp7BWSOwlOrQDBlRpCMrxl9QCs8UjwCmrMFA7YIzDzS
	YfrQ9otPiI78oAY2i4k9VWwjs=
X-Received: by 2002:a17:90b:588c:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b931d0032amr684127a91.27.1797311231796;
        Mon, 14 Dec 2026 21:07:11 -0800 (PST)
Received: from deepanshu-Legion-Pro-5-16AFR10.. ([2405:201:682f:383f:50c1:29b4:641a:2229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm1427734a91.9.2026.12.14.21.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:07:11 -0800 (PST)
From: Deepanshu Kartikey <kartikey406@gmail.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org
Cc: kees+treewide@kernel.org,
	christophe.jaillet@wanadoo.fr,
	andriy.shevchenko@intel.com,
	priyankamani2100@gmail.com,
	rdunlap@infradead.org,
	bolewara@gmail.com,
	viro@zeniv.linux.org.uk,
	linux-usb@vger.kernel.org,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	syzbot+d1b161ed093f317301cd@syzkaller.appspotmail.com
Subject: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching show
Date: Tue, 15 Dec 2026 10:36:53 +0530
Message-ID: <20261215050653.14315-1-kartikey406@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

syzbot reported a circular locking dependency between configfs
frag_sem and the gadget subsystem su_mutex:

  gadget_subsys.su_mutex --> i_mutex_key --> frag_sem

configfs_read_iter() calls ->show() with frag_sem held for read, and
uvcg_color_matching_*_show() then takes su_mutex to walk up ci_parent.
That creates a frag_sem -> su_mutex ordering. The opposite ordering
exists elsewhere: gadget function and target TPG mkdir run under
su_mutex and reach the configfs inode lock via func_lock and
tpg_instances_lock, while rmdir holds the inode lock and waits for
frag_sem for write.

su_mutex is not needed in ->show(). configfs_rmdir() takes frag_sem
for write and sets frag_dead before it unlinks the item, so a running
->show() always sees the item still linked. Ancestors cannot be
removed first either, since configfs_detach_prep() returns -ENOTEMPTY
for a directory that still has a user-created child. opts->lock still
protects the descriptor data being read.

Drop su_mutex from the color matching show callback.

Reported-by: syzbot+d1b161ed093f317301cd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d1b161ed093f317301cd
Fixes: b0841eefd969 ("configfs: provide exclusion between IO and removals")
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index a8717c95e5ed..19f9663daf8c 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2992,11 +2992,8 @@ static ssize_t uvcg_color_matching_##cname##_show(			\
 		to_uvcg_color_matching(group);				\
 	struct f_uvc_opts *opts;					\
 	struct config_item *opts_item;					\
-	struct mutex *su_mutex = &group->cg_subsys->su_mutex;		\
 	int result;							\
 									\
-	mutex_lock(su_mutex); /* for navigating configfs hierarchy */	\
-									\
 	opts_item = group->cg_item.ci_parent->ci_parent->ci_parent;	\
 	opts = to_f_uvc_opts(opts_item);				\
 									\
@@ -3005,7 +3002,6 @@ static ssize_t uvcg_color_matching_##cname##_show(			\
 			 le##bits##_to_cpu(color_match->desc.aname));	\
 	mutex_unlock(&opts->lock);					\
 									\
-	mutex_unlock(su_mutex);						\
 	return result;							\
 }									\
 									\
-- 
2.43.0

