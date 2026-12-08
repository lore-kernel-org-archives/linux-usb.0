Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749020;
	b=B5SFtxBiMBbwXl8w24tKgFABD+pSCCOad3qujhpjqWV1EP8IXVh5aANhuTdCFF2zeKE7
	 KP4N15L3xmXGGVnSdZz6QmLobpql31TeEVTjt0PInHb6jKrxY3Qf+F/W0Dg/LQPx4ycNH
	 UtIPaOkrll35ni6DTy58lcBlIHiV3ZrP9jXjEEa9/y+3p8C7hhflaV8jRt5cAHghVz0hd
	 XqyYzaXQRtBa3hoNW7Ob+8yaGg3hKAmjQqiplvuOOlE/wPobXqSqkHIszicT6k39/p5Im
	 EXlivujcXedqKEy1OZhrJNSie8h3vJyob+hlUSMm9GYdJTEqxIAMTAbCk6A3/9JZuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhU046csnx33Leyw7K/JGfmkQVIH4nfzKZYrOPt34fE=;
	b=S+zSk7enDMe7yk9PibqWm4xJGQfUjtHpntV+mw64RGry0SLZ4Ap3F5eC+WloSTdnyoB6
	 09LI7jBSxkVYA+X0GxMfrOGrrttoYk7ZaMkSRGS+3SHANI9tRB0ZYgepiCsJX8xBCkqw1
	 GQGheHQmKfpdMcLJptbANHlvVY3rXGb8287k4XMAUkzjbBYJnOG1vKVfZ6ISCi3d7Ktxg
	 Nt1wqlBxEE3IivUN+4HweMu/cJRegOZ7jUpJUfntggETNF0DJTEqdeHbLMN64GqZzi+mz
	 FOA4Gsko0bRKDo715S/As+ivwpTxH7KazpqBwQQLloHxsSneTHDKtBwBDxjB8bVDGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8CmVehT;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19B3606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8CmVehT
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso630393a12.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749019; x=1797353819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhU046csnx33Leyw7K/JGfmkQVIH4nfzKZYrOPt34fE=;
        b=t8CmVehTqkzr+wgOBtbk3ncfE9a/QPXLiJNzfTPlJRv56ukPwgjl/zgNgZ7MQLvHc6
         1TWIRdZHMVvKhKBC2q+SdLYE01Yyzfic3TBjseAkLrt+uEx9nEy26HbUgdxIenteZHE4
         t9Om+kQyBiUgBfc265WQdTLGaqTlMc81KKvApQf6yf4KTaSNLwHicB3nShGbQ29O2pTP
         sGgNUYk8dmFuGJKukDgae4Q9JJRjjZyHdTOsk3r/Wrg+oEI0lIecnPoLSZnuVRPR59HK
         sCnwbB+Ne5LSUMJ2kb252rxvFQb0OPIFvjLmlVpDV4w2rz9v5qWbbrbA9bdKwjqHhUjj
         5Wdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749019; x=1797353819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhU046csnx33Leyw7K/JGfmkQVIH4nfzKZYrOPt34fE=;
        b=TgQrICpI5XDZHZgsKRU6a4DBkI3Rhw5Mlbx1Chy1VFWUHYv8nphUh0vHdvBsBE7qPD
         BpD7DPygnoTDZnn0wUdkDK4SkzeZFxBurhL48OeAfoWcy5Sq6ABwP9X0Nxbu5FetoEb8
         J4DJaJHpFvsPCJL2TtM37aii62vAgd9PSbNYAZZP+NZr4eVPtpzFbQpIZGXUA1Ip0WZ0
         N1KQmKsbvUlH0u3Wg2AItLotbwVMNSCVUzVTQHMxpBJ22sOi3iKJp9G7xX9Ibcgv2xNU
         0pQxIr0jm9RWFkjAQFH7fSsWxAn9//3WW28qrWxIr8Tltrviw51TL5hY7btIDzW9Cnm3
         35oQ==
X-Forwarded-Encrypted: i=1; AL+hErEJE0su/b//OibjLmqnd02UFl3SFRlXuaNLz40cV8XV8btVPg1OrRSTsNIFRaFQlyIlOgORt955d5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YB+BfMTYRzSi4WLVjFkAJmIJnji6Xi1Cb/7Lr3rwcGTE9SkdJ
	8UkJrkIr8gFzQPWgsA80th0Ef759Imi3UZMPMs8TvmCKOpH6r+LVH1gr
X-Gm-Gg: AZFdTZf3JGCaDHLXrm6sZS2GRvkizFVjD/IKgnkQint00lY8q1hh/m8YnJ5/in6DfWf
	cFV6yMPiZzvfIF7di9R3J+jW/zwIYI6mcB3jH7Ctlgl+tr1s0XE9YSBUDwR6NYX1y5/l1uRFJ44
	qyYhyyCtB3Ji90yJsUp+5YMMr9HO3R1ZLgNHJLHPE9n2p560JwxfMguVm3cgIcbH2+ivs1ACl7w
	1ic0riH5RdVAfjW4pLj7V5Pw3DQreMI9R21roGu1SYPZyVRnqqE/Znf+JSgNwLBwniuTFD0OaEo
	9rs0DzfN0lg0KeO7eQLLpVjtgx2jjtvQbpq2C2zK0ggjfYruxU5G9xiFygUvPbzTfOz7Qd/i5s8
	aY+wVktg0pcuqt+x1qiWG3jjOGq6PbaTHfM5fkAi8syVqfxogokVFWSn1Uee2W6s9q9bZuHgXFx
	3APDcpbgP23pG3Z7g0Fg3sOFbrldJyJzKJweMeTvs7Rd3D96QcbzUeJqZXWuoS8EuLH4M31r9Qh
	SdJZbbjlZS0BIQFMjqclGYk5jRnMBZRX8Jf+I7MPma/Kmp8hg0l0jX3Twbs5uzt/IN2lnAf1owS
	iNAhBYi9svDP7VpgWtg=
X-Received: by 2002:a05:6a21:3287:b0:3e2:28f0:b360 with SMTP id adf61e73a8af0-41abea5ca8amr2769199637.0.1796749018946;
        Tue, 08 Dec 2026 08:56:58 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm1734772a12.30.2026.12.08.08.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:56:58 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v3 0/2] USB: sisusbvga: avoid prolonged initialization on failure
Date: Tue,  8 Dec 2026 22:25:48 +0530
Message-ID: <20261208165550.446651-1-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260907074308.109603-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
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

 drivers/usb/misc/sisusbvga/sisusbvga.c | 133 +++++++++++++++++--------
 1 file changed, 89 insertions(+), 44 deletions(-)

-- 
2.53.0

