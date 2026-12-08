Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758586;
	b=xn2g4sGoXk4lX+MqrL5D55+oc96wPQBXPNNIm5vEwFRx/7VMI7cgaHzbxPBNm4Go1nVU
	 acOiXzLiyCd+k/1ghHzYNMNteN7RuUcChrd18bSD0RCwHcwmLZDxa16l3ox9OmhCSyppl
	 piTHkXOAtdFfjX1ve8riD8USW3LpnsXgUHc7HisbpBy03FG+gON8/hyW4w4RA90/KB3rN
	 or447JHj7msA0uYqSjJas1i9Dm+1qnjrvAmpLp/pLz9ewuCn8J/pXNQV0dMx359rLAo4g
	 lAJZgx2O/9aiIMfjYJLboJFbI5mCJ75TPuS5vauotUDzbNpCR5mGQTFdNicNbwrcumw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V+Wdgl3fm7sF3Vj67+Htd+OPK2i1+DJrtewqbVc9/MM=;
	b=3xkzftZakH6Gx0V6lOjiiNocRo1hoMcBQaqyGXSHueRQcRKTZVse1/sIkFzWZDq6V6p5
	 z5A+IaNhn2i7HC+DZ9x5SqZ/wP+AhXG/rpNggiN8bKst9sUgM7G5b2CN5zVDJjROCr5GI
	 0W5ZuwdmDdYCXTOhuK8YwLPsE0HfNvZRlUS/eNywOaEZ/Z9doyL7u42jg6dmtYbZ2YCbu
	 W7lM4udPi5wktQRSu+IV6bRWVydKFAQ+7kE9HbcSeEXmlLAZqzdFaukUDBpX1HG5B1WgX
	 PXTCDWAG7NBMp9qFINR/jcBynNtE/j0/aWbdW9s4/N/yBH1VHgVxkIcgiy/Ri1jObbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNHIVePQ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00A8606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNHIVePQ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso186944c88.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 11:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758585; x=1797363385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+Wdgl3fm7sF3Vj67+Htd+OPK2i1+DJrtewqbVc9/MM=;
        b=JNHIVePQ5gRm3oWAYfALezA+g2sGXIPZ/JfNFxQqlGrwMG15pCA/bdGrj6PH9m3aeV
         PBedED5cD1od3dPz3qLxTkje8ckkstfJgEf6c3ADAY/JT4HhzAy1PaQ1H7yN8nFEO3K2
         /Ieblqod0a6Aqs4DZXwGIfXhx1dnYARZZZX23maWqAlkU+q7Xt6AcwUdZrwPcksosuuG
         SZ4AA2++slwTdDrNEHdbCXtWE8U/UIZUB+BLWvnV5d/CP4nF4GjqTEUixAKf55Sgo9l2
         01HmTaYqU7hx3fYYDiMoqywcYdkRTlRgexvnUaMXmvkikKzdqyZJL+Wt57bwS0m+SNzw
         Navg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758585; x=1797363385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+Wdgl3fm7sF3Vj67+Htd+OPK2i1+DJrtewqbVc9/MM=;
        b=D/U6nv0GALrBlvJS+StBur/MTwCiaNrlcjUCzmb5K3N5h5ze0fm6O3aY8R0bAX8U32
         IFRbz2uRuGDkm0RaBxtspU1JXKKd5f8hPAk2ykMy5W/sMcdZR7HrCHzTFhGeQTMoGHsQ
         ZYtoEBFSbXuD72sgnFyWI/RVvsrAtdA8cxEwDBVYeF7MhYlu8C8MgQ5rT+VspPHMfK40
         eciaahifGehuZadaMfO+eAioNyNwR6jVSP+zcqNLQZtWr9Y20mKxT1iR+TBrDEDwK0DE
         IQ0Iscxxa7MMT3gP+mRNNO5J9Yim6Ban0sAus5vaQD3fyP6xrSViYkdjFaAc93jPnqZu
         /4cw==
X-Forwarded-Encrypted: i=1; AL+hErHUUlMD4JQFCrsmU2WqBgAJLF/Zwy7KBvXWw8YaWS3DGzNlLswS7ct7fbk05XY2a5SaUDiokEtXE94=@vger.kernel.org
X-Gm-Message-State: APuU4Z96+zbDsXhKGaDAS/bVIcORNExUhcoZA5XjqNF+3Q5CDdK7B/SJ
	TRnDfbx6gtNR5OPWfExkTwwGLaGhGZkmKEC62x7bZQQh0937P9V7dweT
X-Gm-Gg: AZFdTZegE77haZjbSZ7q/A7u7RC7W8RdoIIj65KlxzCA6XdL4jBTQwBYpSNygF1poM0
	11SNiqDN4GOAbvxgYYwOIgo/f4K2pMCWiJO332+lPwPrtBUd0bqZZsj0EHSNyhEzLt1Z9QC2j3g
	uSZSBkbaKYOgyZSVlOe828eUgBZezdG4GYvbMZCDOsn2PiJNaLZf/5EEghBApuMX0+T7SJNb9js
	SnIrTasvSyAnlfWcMuCt47/+ay5WFdIfECshu6xKmbmxssN5uZYT11+UUHXgEY7iq652NxmcIna
	r8bUEX5UHiEpTsqUs7FUdGkiPLZjnAgygAWSBUvkSYEYC/oKxqbCZhvpss+c7menLm2aosQNaJP
	3jBMZGgUnSzKgPDUxFH9/XNjEwZXfvZuyEJ33BB5Rzr4VI0ydpByyhYBks5VGc19y/eC+dvPn9J
	CDeFc0zRHQg/DZBWe7l7AmgC+lOUy3FOO6IrrIPrcRGj+JKiFZcl2xZ13OpEs2frAzqgePS6I7s
	AX1OuYFsUuJILMrRsbSEZqeontauj5etsI6ia+dHForKcgvUaqCYVu553V834G15x82N3RGxC5Q
	sNxhFWpeKQoZML0SLfAzt8DDqIVRMLP5uVoE642/
X-Received: by 2002:a05:7022:ed0e:b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b5fe84a2c6mr140501c88.27.1796758584641;
        Tue, 08 Dec 2026 11:36:24 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm493953c88.14.2026.12.08.11.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:36:23 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v4 0/2] USB: sisusbvga: avoid prolonged initialization on failure
Date: Wed,  9 Dec 2026 01:05:47 +0530
Message-ID: <20261208193549.463204-1-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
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

The USB core holds minor_rwsem while invoking a USB character device's
open callback. When early graphics-device initialization fails on an
unresponsive device, retrying initialization in sisusb_open() and
continuing through every step in sisusb_do_init_gfxdevice() causes
prolonged synchronous USB transfers and timeouts while holding
minor_rwsem.

Split the fix into two patches:
  1. Stop sisusb_do_init_gfxdevice() immediately after the first failed
     USB request.
  2. Fail sisusb_probe() if early graphics-device initialization fails
     and remove the initialization retry from sisusb_open().

Changes in v4:
  - Reject unsupported non-USB 2.0/SuperSpeed hubs early in sisusb_probe().
  - Register the character device after sisusb_init_gfxdevice() succeeds
    to avoid racing with concurrent open() calls.
  - Kill in-flight URBs before freeing resources if early initialization
    fails.
  - Add Fixes tag to patch 2.

Changes in v3:
  - Split the single v2 patch into a 2-patch series per Greg KH's review.
  - Moved version history out of the commit message body and into the
    cover letter.

Changes in v2:
  - Also stop sisusb_do_init_gfxdevice() after the first failed request.
  - Verified with syzbot against the reported reproducer.

Ayush Yaduvanshi (2):
  USB: sisusbvga: stop initialization after first failed request
  USB: sisusbvga: fail probe on early init error and drop open retry

 drivers/usb/misc/sisusbvga/sisusbvga.c | 195 +++++++++++++++----------
 1 file changed, 119 insertions(+), 76 deletions(-)

-- 
2.53.0

