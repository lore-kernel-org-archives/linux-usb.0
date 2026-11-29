Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960155;
	b=DnwSsyYpmzkFs+IuSr1uFKFCCX36woDSDO7AOVipcEddK+Rzg/Z6S1m0NN3hO9VudpXj
	 Jh++eBnCmsrKlHmpE0GCT49UcEFm/XBBfrcNLSvohWCOksDs6mGJmizyv53UT4V7z8Ko7
	 0kHGgR0HYC5AmbSrXWayv0WOnNt3GSl8X1GYqsJKPaza6ygZO51RuKl/xYqwleho9ZzS2
	 sBmrdJROoltgTtbdeVnfSj4p6djZ8gpUdQcIz4Azrozs2DMHb9O2U32Ux25ePsNZ3jhyi
	 HaUvQWSBpc/7L1KNtD2DVODQphGMFJ+Xt/s83QK/4RGAtFxGg9bSOqvtyueboqJQJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
	b=LyySqPbL8JsFnehF3I7zXNrZDcSVCujjWdui3QFsvxlYJnQEhVNa3pTGQhdsli3SFRHW
	 kDOWEgIqB9AT5GKTYcxj9MV/lFCUGlE6LRgGV9wWpXabqmK33Q0gpWsEwoRYplGbffVem
	 EXDa/B98/gnr6joedl6vNJj+EWMjYRWCLez1WApcMlpbZxN7bqWStC/PIMLvKPffneQCa
	 SS18j8MKummcFqlrLwn672JP369DJsjZIPHYZuBm1u3PyY8kudeQolO6Bexu0D9ovmFfT
	 2+m3V5W/WyxUZYHOHS2CuudoX27Oo4mDepjtBS/+kPBxiPAe19zmg/mdL/3pIO37p1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/ZzvJG9";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86937606A33A
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86937606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/ZzvJG9
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so661506c88.1
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960155; x=1796564955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
        b=g/ZzvJG9dLLZiaGlU4b1Hem7aFHo71EK57jBOBSTQlmmQMm7zbv6lkgSEjTajqL0mf
         dOIL9B6tebrvMM1vAeQhteSeFSX1icPLdhigTpnHr5MY+8MVjanWiju/mJ2P1XA2aJ/l
         P/PmwChQoPJ4PDgAY40R9X51oFO2krUmBOycHWvny1DsM8C8ybNu9C1BwXTvh/OqV99c
         AIgugZzo40vc5fobjVH8bp5kfCyBg7FHmrCL2M9bH5phnAL9HHvNZD2RqBI9V+4Y970p
         iygmM2WVqRsxlKZNtQx02tKRIZupVRFjlixJYM2yBK6c9WZ2uUIixVuYin9xCYoeiV1k
         m3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960155; x=1796564955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
        b=q2/8ZIKXJXF0RP1UhCv/YIiMkjOnX5Bio4TqPBKRE84eUZ3izdkHprYa9XjJKwyZEf
         4DJDVKRu6oOv0R6iQlWFwNp7OY2hyQUCZJyF4qbySH+gDxy7f5id5wwMfwqBpNS3kRnD
         TRXP8dVWIBRG/jvw9DO9rIYAQ2IczmmvsM8mbIF869Lv0A/GJs5SoU2QdXFZ9QzcqjZl
         bxbwbF3KRUD0uLGTvp/K6yD3gVulYqZ6zZ6T7L6axymzfLHaH8iIraEicMhkIPrBwYVZ
         Vcxb7crkEcx41T9q6iZUKVmfH4xH77yWZTK44hulBaaaoZp4HtQdq0LfTiQkdyjSKXyu
         x/EA==
X-Forwarded-Encrypted: i=1; AL+hErHEyQhd5rbvcfq0JHQSUaeC20fgdHYBYPIV9ceS85mCkWmt3NPc0evH1JkE6oFR1wc4yRkYEfoee+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+job2c90CUHfOyY4ty2Jpt+yGZaA9h4zEphTkNpdBxutB3uWkN
	OZ9qbavWio3Xe8rcE0cUwxzU1LA5Kz3JGFYUYf04AIjO0D0Bvxhlli6t
X-Gm-Gg: AZFdTZdm1JuuzXD6ZqUf6A4Eqn89QFfJtiVwKpr7WBqGQGC08jg1OGELCWckBTxe3r3
	7Azq4jkWdJNCqBpStIMRSqPNCwPhlyIAn7o7NcsQNiKOXI54h4MxXqetdR2dP8HH1kqhWDw3G10
	R/StazdOa6ZYH4TtT8xzv7RKDpdJR7a51JahHDznt4pg+T1RF9VsZ8qwPZq7X09/03Xretb+yrA
	T5NGjivupmUFi4Rh6Q2hZkgt6AlQk/Ed1hWhJ6C3EzLNdfDNaB2POUanjj1PS/iPZTOogwOF2fz
	tEcPjBsekaO/G4iwZLGPTrbhnK0MVHu+G38+qtjNdeJ9Y0+NxTQazW3QQU7C3GB3kc/ljlO9IuI
	llyLYSHD++R1uavE2ho2G68JGmwMan7L3d9u7t0Xc1fn37eMOjEvAC5+6Zl3fy31FtB6fcEG+EM
	WzSVRAbyB51y3LVt8kjnaDwbznmFgBwJ8dJjUhB/d1kjwEZQIHubZmiDe7Zo7uAdesh7tRi2aGf
	Aqc31dfE2+QTnoFx2tvyzt3vqLSbbscO0X1nielFBUjgHYezU8AV9NrjiV8JTf9mUmYgl40aXtw
	e2ZW0sxOBKTkK4PnrFwGQcHroyVgiRJRlk28ivYmnKe1mB7zYUxSO5CQwW+5n6K1u3sYlglstOl
	KePoOAw/CeoIBBzjxY9hNWQeuJparPz/ho62MvFnR75bQPTrcMK83U1O9nQ==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr28231742eec.25.1795960154685;
        Sun, 29 Nov 2026 05:49:14 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm89237453eec.15.2026.11.29.05.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:49:14 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: f_tcm: complete the Bulk-Only Reset status stage
Date: Sun, 29 Nov 2026 22:47:52 +0900
Message-Id: <20261129134752.422736-2-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129134752.422736-1-dreams200260@gmail.com>
References: <20261129134752.422736-1-dreams200260@gmail.com>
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

The US_BULK_RESET_REQUEST case of usbg_bot_setup() ends with

		bot_enqueue_cmd_cbw(fu);
		return 0;

and never queues anything on ep0. composite_setup() leaves the status
stage of a class request to the function's ->setup(), as the
US_BULK_GET_MAX_LUN case right above does. The host never sees the
reset complete and the control transfer times out. The request type,
wValue and wLength of the reset request are not checked either.

Reproduced: a Bulk-Only Mass Storage Reset
(bmRequestType 0x21, bRequest 0xff, wLength 0) to a tcm BOT function
fails with ETIMEDOUT:

[   46.051694][ T9631] usb 1-1: usbfs: USBDEVFS_CONTROL failed cmd tcm_bot_reset rqt 33 rq 255 len 0 ret -110

Check the request format and queue the zero-length status stage.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_tcm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index f7dc09f4021de..c46d48cc348ce 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -466,6 +466,10 @@ static int usbg_bot_setup(struct usb_function *f,
 		return usb_ep_queue(cdev->gadget->ep0, cdev->req, GFP_ATOMIC);
 
 	case US_BULK_RESET_REQUEST:
+		if (ctrl->bRequestType != (USB_DIR_OUT | USB_TYPE_CLASS |
+					    USB_RECIP_INTERFACE) || w_value || w_length)
+			return -EINVAL;
+
 		bot_dequeue_req(fu->ep_in, fu->bot_req_in);
 		bot_dequeue_req(fu->ep_out, fu->bot_req_out);
 		bot_dequeue_req(fu->ep_in, fu->bot_status.req);
@@ -475,7 +479,9 @@ static int usbg_bot_setup(struct usb_function *f,
 		}
 
 		bot_enqueue_cmd_cbw(fu);
-		return 0;
+
+		cdev->req->length = 0;
+		return usb_ep_queue(cdev->gadget->ep0, cdev->req, GFP_ATOMIC);
 	}
 	return -ENOTSUPP;
 }
