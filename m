Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284782;
	b=gwiblO9jveEzB8iRvoZ2c1zxhuyLKQzl63CqyLhVYQahA2qAsbD2+nJDl1j0b7E0HW3O
	 oCAGX0RWsQcnUB7zksIvW8IKwh4qyL90mPgbtfcqJ66Qg1J0jF5K8o8tGaNQwVoXollTv
	 9zjujh6hWrYhyjs/GA8C02R7wYNRiP5Ye1aO8sN8AIGir2l56Dg7pWLKDvZwVGN6lW6Wy
	 JP5N0K60QFdptP3b7MPTdG3HAk04w+8gOSzmybL2TYfmVYidh/9SVidA3xe6vJElb+UBE
	 X7otcZKB2bZCxyjHeGPb+lfgJ6SZiDSRc8626Iw5i/0wGX8gSzqUp9N3QL9kIS/QtGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kCyhXz8J2D7zGIWb0o2FAnWrm8IwDovbZUw7033hCEE=;
	b=jPU+Uimz/hwpNHnYu9MOT5oO9CiwwZarIbyU1doAQN8UfvCRfsmXAZXG/2mBqjeKlsc3
	 tKqZa1cwD54i4Jxj51xR8LqDz9TSArEiPef9+/0BN8o01bK934HOe+6EMvhAIEi6ynCLw
	 ycpNbELjbHasu8GI4xOGpaC12ZL7NUJGF4xuUGKygazRguRKIs4UH1o7KKGqwxk4LrXc/
	 bs9qiON+x43I8tNs1C/gNEn6F/7hLHjJNLz1Lq2oL3E71um2AeXdIePVao60gXVCNUar7
	 2Sq2RLVYVS6AnjPl7z+aYBm4PKScHAg4cWncWhdA37UIMTLDo2TZPyD5YcoC0yI1j0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4umL6Ey;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C538E606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 21:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C538E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4umL6Ey
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so45224eec.0
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284781; x=1797889581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kCyhXz8J2D7zGIWb0o2FAnWrm8IwDovbZUw7033hCEE=;
        b=B4umL6EydlG8iIRrBWT2TV3dhAsB2KvTFI6oVkpb6UV6k7ciAVBNz/8p3Cft2pjN+s
         sQbrE+6edQuFX656aPflh63GrJNbbHGFWmvJdiqNHsWECB7Io/5uTSwtSokYmgEWPyDv
         t2mKSy4q8FT1fJe5ONQGNQMFQyka1qAJwGb3U+IR5sMrkRzi6krH77Au6zqqNRGZNlv0
         XsboVgxQNn3psPkXqAGGc5TZhVKOGMBs1+siYlbZ2ophTphK6u9pqjrqauwxgnPGU91T
         T6k/I6O/xpcKnoWQxAMZVzlEtj0/DQb5+XTzGJGnVihXF5jlefGG200BHao0Zf2rYSI/
         RNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284781; x=1797889581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCyhXz8J2D7zGIWb0o2FAnWrm8IwDovbZUw7033hCEE=;
        b=sytKTQ+iMt3E/W5xD4535BkgVoQuyfUM7WAYdYbri2J5YxadzozGJSb4q85Bm9PLQX
         1TI7gBE+Tt75W/QMURj/XSYssxTuLieFG3lvYDFoGpReeP7ZBH9hxWvAGHjAd8P/S3JZ
         1JwMvzszvgAQYd2AhgJcYyiwuUh+H3b0UMcr+NrXmK3GX5sMWX+9Q9Np3NdKFi1rX1Je
         f4z+ZlGj8Ze6bmTSrZBg9dHnU451aNvBXXSHaJlkVd92iARhISY96hoWdvo18s40UNsx
         IoyWdx5qGQj8wDxGwZ0Vozvbw7U2mv8ZFwzQu/U35zqK+pddKLp8WqJpzHR0LMqTST1I
         TmYQ==
X-Gm-Message-State: APuU4Z+MccMU4nFH780MKRgglcl07/OJBS0ZgGTsqOjCVtpg0heENLe5
	OCLlqOb161JfYKly4fxBzfgIkoP3SW/1Yd044elJ3KyBdn5d3qXD3apE
X-Gm-Gg: AZFdTZctD9iGwZNMyDfgHr9Kay3vv5p6OQg9lBpE5zgZaX6JY5l6bkVmmelOaOdLHz1
	8ESeVSldhAleg7U7goyEvVHxtpIeYmwYBBhKEgACgogrEy3fmZmTsL6mt+z4SHYnAJbXr7ki9fI
	y0yl+WRMxMtZLjvGONivOpoQrXf3bhvBITFkX554VEB8x2Zg2PlvTq9VzbczbZTlnKrhHpfYXpN
	vUj3SH14aqHTEqeMVMTNCFVNNfdstwCu6kdbqFfg0TxNdyMUYUNYUxpC/LrjL5NOd9R/ww7kQkX
	EDovEuMkTrxgxFr0TMH03XLw8jlObZ31b9rPpLC30Ds/1Q2hOFRtMDwSL7SQ2hvojj0e16RWws1
	QBCQdJ9ysrDclyhC0ENopJyl7R0cgnXnTBZaXb7MTwBt672XoduVfP7AL3iXK5I9BTGUg5OuuLj
	LI+1GEX7YEbIp4e/5YTSj3pBWHmX6OVPocFh8vIJ3jKcLKFEiTUE7vcDPUECEND/vA6IB38f1QS
	CZuM7JgXtLcloBzVK3SEC/u54zpaEyBfeGWw+binC0Oer9tFRZVgg1sms8KhwB775c6EhbPV18F
	SdUQX3iGlSkHwBbsBBjibIZm5F9XGfiD9mwthI//EK2uPzPg2X6SoOuN27Unw+SyHRboLU9tbQD
	jzBLgrFOE2EMRXHu4bJueNmhCv86H+eHEZOZrRUcHfPON
X-Received: by 2002:a05:7300:2153:b0:387:6eb0:fc90 with SMTP id 5a478bee46e88-389fc93c403mr9990438eec.16.1797284780681;
        Mon, 14 Dec 2026 13:46:20 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm26951902eec.24.2026.12.14.13.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:46:20 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	tiwai@suse.de,
	joshua.crofts1@gmail.com,
	skunkolee@gmail.com,
	christophe.jaillet@wanadoo.fr,
	x-professor@outlook.com,
	aichao@kylinos.cn,
	nogikh@google.com,
	trintaeoitogc@gmail.com
Cc: linux-usb@vger.kernel.org,
	syzbot+ba7702afee9d7d1375f0@syzkaller.appspotmail.com
Subject: [PATCH V2] usb: gadget: midi2: disable endpoints in the disable callback
Date: Mon, 14 Dec 2026 18:46:05 -0300
Message-ID: <20261214214605.33307-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

In dummy_hcd's find_endpoint(), this can end in a use-after-free at
`if (ep->desc->bEndpointAddress == address)` because when a gadget is
disabled, the function's USB endpoints are never disabled.

Fixes: 8b645922b223 ("usb: gadget: Add support for USB MIDI 2.0 function driver")
Reported-by: syzbot+ba7702afee9d7d1375f0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ba7702afee9d7d1375f0
Signed-off-by: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
---
v2 changes:
- Setting midi2->operation_mode to MIDI_OP_MODE_UNSET before disabling
  the endpoints 
---
 drivers/usb/gadget/function/f_midi2.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
index c02d6f11be14..295f8cb5c012 100644
--- a/drivers/usb/gadget/function/f_midi2.c
+++ b/drivers/usb/gadget/function/f_midi2.c
@@ -1453,12 +1453,26 @@ static int f_midi2_setup(struct usb_function *fn,
 	return usb_ep_queue(cdev->gadget->ep0, req, GFP_ATOMIC);
 }
 
+static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
+{
+	if (usb_ep->usb_ep)
+		usb_ep_disable(usb_ep->usb_ep);
+}
+
 /* gadget function disable callback */
 static void f_midi2_disable(struct usb_function *fn)
 {
 	struct f_midi2 *midi2 = func_to_midi2(fn);
+	int i;
 
 	midi2->operation_mode = MIDI_OP_MODE_UNSET;
+
+	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
+	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
+	for (i = 0; i < midi2->num_eps; i++) {
+		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
+		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
+	}
 }
 
 /*
-- 
2.54.0

