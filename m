Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573153;
	b=Y0IrEJFOTN7QMu9VnqyPYh5SN24Hguxu+OQI+BspjwdwWBY06SYT9wO3uiP/LLNfWlrg
	 DFsQxGSMOSowIC257TWujaFseECK1KXUff3rtkp7Ysf4zs541iu5uTbyUbyrLh1bqOP/I
	 O+zXsrTDF0Vdrdq4Yh4EONg/MsMnCCCgq8p55KCtCMEvuC5tQ7FCPy4xlWvn7tg6ncn9X
	 q4FflirEUY+RGmNon0a/de5e0kBiED+SEaBbkNvRYtYUcD/6Kk2WRyrzgQJprr0LRlVci
	 AhpxBEEpNVSJSK59orDGfRApl8wd+M/3t+YRezRsZmV1xMoSS0jObcNlzkDipgDvgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWmRFMIyZw2lOWHHJuyV51sIwfZ/AKfnEmltWSNCptI=;
	b=eOCOxRg2LxG3KPacY4duop7NQlil47imcLlhm/05xZITb2CN6wK/VDTL3CLfAFJDXqxe
	 GIdbK0rkyvDIhupCFZT/cPGmWJHRlnjquuX7LFcN+dP9GB3rqsHBqGq5bXri+X8mtOv58
	 7gqTog+6b8ceHgKdIWg/y2F07Az28hJk64vLg9XqrPF8epUNbsX/OJdBIeUWLHE6ZXqkP
	 Bns8qROzmkiC6Xa5gQlTnde+iBgQ9OV7HGDUgTUIVhPTObaxP3vREO+5aeV1VKJlwVXyZ
	 A5rJmwoGRz0XYfPR7oYvaQ1SfmEiQATt3ObPa+mpUxi8BUFnrrxFK1vbO1wPFxRyO0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=AN9jA474;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36892606A689
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 19:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36892606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=AN9jA474
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so891469185a.1
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 11:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573152; x=1799177952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWmRFMIyZw2lOWHHJuyV51sIwfZ/AKfnEmltWSNCptI=;
        b=AN9jA474iVa4D3iEmnqo7DYuwDGMqlFM2EDK2hFJjwjuwjxGerJrQ0TltAleW8m4K8
         erZQmXmW9ILTLujLyBN6wEEFz/QUJkdnFSznvHPmIw+eaqPfyLQyMhQ/Lkta1v5Xr1b5
         QuC3EtC3O5+ZjEXCkiVGoAzxLo9KZNQjI1nPCycwBHrbhZ3kUwSCW4BWbYgROpqJu+IY
         WiV8PZ2tT4hGdOYo453sD0aJvPoQiW29tTNi+Rksv4mfr9UtyYe7bjIiNwkJbLUpc0sA
         2hcvSRI9SVR8c6F42Hu0VV5Tou3M9cY2NMvMOBAmbVLYp+k7z2ZYJCrEnKCc4oJpZ0Hb
         ivAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573152; x=1799177952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWmRFMIyZw2lOWHHJuyV51sIwfZ/AKfnEmltWSNCptI=;
        b=WvHhIOPy+Iv5AAEylL3eW2S2dj5ygzZrzcvSqUDXHlog7DQPgP7Xv+LN9P4d/qTnFN
         M3sOdvyqZdVEBSLCCPheJGopFMquRoy/5NKSKeeamHeKtETs+BVku+0odIeUH+Sqjelh
         Vm3RjmYZBp51D1BNe9PoxQqR6m69BR4FfaVVdimXUJsLLAuVKtV45BKsG0TcGH/QhD3l
         pb2TJH+p0jJezPMPDxAc13uuAyBs3kInaIrJuEYTyV4KAkvxOfFKXM5UFTfYA94ks+bT
         kcZ1jLsNapok3efNy+KQS6C2EBvQIwtLvEFs9S1oJgKWdWeiJmkmJ+ZRcK7lalafPdh4
         fMAA==
X-Forwarded-Encrypted: i=1; AL+hErGeWp78EiTtUNs9QOaj66FRcYqM9yqc5fu5rbeUZg9agxpGpTGwWmmcrTQL/b2Agc9yefWvsbEAeY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELGayZbDvIhjtf6L7HtN0Zt02PWuVl1kFkefwBAII7B6+rRpAV
	VN+xLgXoBwk/lvLQWK+tAOiNMUf0OuiQK5Fi9hfUgeHe99us2fwLAqORt+/WRuflC8Q=
X-Gm-Gg: AZFdTZdx13lB2vrjraNGg71KXreT161j9zb9MBimlnaxmOut+D4S/zDMdC/cqokILZY
	0keLQxEIoLoiU85DE5vDiueNtwTmZGeZQKyzmrXU0D7sHSoEcZBFCqF/BtzwEJH/Ui+bcN1pc/S
	J7To0C76huqdojosBZygUppEQKaBlHmOpmHc/Dtu6UOJBzvaltnbsLVGR6Q5UmQg/ysD2rHHKUx
	URqxM8GR72pKy1sZKUn5G8+k/EWuTw6GastcEswQLcFVEcMNjSL7T2EYiCtim7+7IzPK7UP77e2
	z+LcuneY+8swfh5mV2BL6A1HuFMxDJcgnPU0FzROH4tCvNEtVCEQKPuJC3XgLNnnCquElgliZd1
	n4jNLqAy7x9cUkPJ2gdqZuJeGlTh8l2t1nY8DA9/wZJZ+5znGTnWg5CuZsli+u2RpbmGrGxlbyJ
	JG2S2K+SJ0tUaEozAO7NCsvv7mhDIhm3VOcCw+wmZtHg77GaV0XSAeScu6FIsA98uqSMMXOfQFO
	rEvWlmz5wI//hm5MhVONmmR71JnJu5DCP89m1t52MV2J4VPOwM6lfhzuZ6V+i0osZltwclmwx9t
	TageL9j+go44UBoTG1roLjOEG96C3201QEPzKlyNJtxnPrSLhgeMgEilP+qtV0Qn/J9VmBaA/Hk
	o+NPC/NPxcVRl0x/yzLhqs4M=
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4589762585a.16.1798573152029;
        Tue, 29 Dec 2026 11:39:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9582b99f58dsm1389631685a.43.2026.12.29.11.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_fs: fix transfer buffer leak on early errors
Date: Tue, 29 Dec 2026 14:39:10 -0500
Message-ID: <20261229193910.71634-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

ffs_epfile_io() leaks the transfer buffer if copy_from_iter_full()
fails, because io_data->buf isn't set yet when ffs_free_buffer() runs.
The endpoint-change and usb_ep_alloc_request() failure exits leak it
too. Set io_data->buf after the allocation.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 772a7a724f69 ("usb: gadget: f_fs: Allow scatter-gather buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline ec4bfec84a86 in arm64 QEMU with KASAN: after 16 faulting
64 KiB writes kmemleak reported 16 buffers without the fix, none with it.
A reproducer is available on request.

 drivers/usb/gadget/function/f_fs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d003f85156b0e..f700ea34bc7cd 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -1101,6 +1101,7 @@ static ssize_t ffs_epfile_io(struct ffs_io_data *io_data)
 			ret = -ENOMEM;
 			goto error_mutex;
 		}
+		io_data->buf = data;
 		if (!io_data->read &&
 		    !copy_from_iter_full(data, data_len, &io_data->data)) {
 			ret = -EFAULT;
