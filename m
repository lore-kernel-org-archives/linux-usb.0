Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070750;
	b=XXYpS/Lya7WmTw36R1W0bG/qN26I4oWVSZYLwZswPEZN6yn5Su5Td0rUc4m7ceDSgLzY
	 rRkeXEUoJJPfHa2EJXCKaH+BzjgKCsIsmBdKxbIOMGglHLV8KTIZS9X6Jet1YoM6TguwV
	 RnS2nUsw/YJeke12wYPRceeeGwDSgF4rD1QPFP+lJd+2N6r/wuzXf5/Kf6FUCYeW/10x3
	 QXckm2wbqGXZHtLpimm6l25KWfmFljbtBU+bf6ja3XV6yfEYsCy/vOAM9Tjvv1tW+4EJL
	 h3YCjWND7H/jt4E37RhuRXlLyH6OG0YAtrozicZeJMnsIy6fUKj45iqOPUHgRbmvIRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9K3dUSuOo+3ZE3DGwtHB0Pd+23aQobrd6bG+JlYf4XE=;
	b=XDznuloCadCl7FJgcSvddTyBmaTRmz7iWzl6Vd0bnVuRRI+57r3tH78BvO/vpKa9DEyj
	 jOzX1440u8R8485irMBY4c9QDbzr0EPnyngdALzKcfvZg7CwdOP3CblVcnAYrHqJEuqqU
	 OW9r02M1Fc4kUWjs9iMDNp0wFVRzFk9PtE0JHmY5Oc4xE/rNmIMHyGwvm8OLq4dPEViNz
	 ob2Jxob8Yg3x8lVm1ZE6JeNGUvqG7mLIMiJLllr3brN1LuMATJXPNWm8H/1BG6j904T1+
	 D8Mt7KrmgIwpWqoS2Kq/PYT+yRtVMmTiyuo7H8ZLPWQWNekMVyUZcWQBWsp03crqU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZL9HV1q;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57381606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57381606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZL9HV1q
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso839092f8f.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070749; x=1797675549; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9K3dUSuOo+3ZE3DGwtHB0Pd+23aQobrd6bG+JlYf4XE=;
        b=jZL9HV1qKPxngC4v29UWkmZKeLPTuX7wTozwn5z7usfkmp6cqJa4AzW3M1A4IIuWXW
         E8w9kX/qbgFmdx8VFEBDsJvufWk1zgTyB3LFeGu73WPPtEr9QmlB8T248KA32LuRPvdu
         KzQjVXVLhlkWGsmv/Hkm47d9cQrMpJFilXfhaZIBZNuVF4Ea/qa8p+RQLILCM6fZ5uve
         zhlejNMA8Z63RQmr4AxRXENLU7rRuwZBYkl+cTTkImf6iwgpXQSzmyzlvYtUpoVETQgY
         dy0EMbC3M+crHSwxxZS2IaXS88oPFCdE28xWzmFwFZaeaUev3x4pj8akROd2//MuRrhM
         Wexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070749; x=1797675549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9K3dUSuOo+3ZE3DGwtHB0Pd+23aQobrd6bG+JlYf4XE=;
        b=cMVMKT+ePNJ8Ee5++4zGetv+5K/5traVZbQO5/5KgPL7g2qcF7C9hgofpWyvU+Ob1f
         9jgzPTbw6EVyxJE0Yta7b858q5NJfgxjULVMelj4g+2QkBnoYBvWHDFFuACc/DARDuQY
         kIBkiK/qf8y3+l8coTvH69MdUIjh5ywLQtd7B1wmIV20DTPMpyzojVIUgdPdDnh39c3Y
         jg4K9shB0luUIOACzCmSbqeivNafDIyXYMdMhyhJK30MZk0jWJpiTkM8D2Ak4ZTTq+Tf
         hggRlfjXwoLgKATOyPkm7JhrvWYJpvhTFfZ4QJOiXL49iB8Ag4dWeKno31TNrLu3t4M7
         wSjg==
X-Forwarded-Encrypted: i=1; AL+hErEoZFaEc3gxcsOAjB+G3bLzFho7+Uh/CDbBRWNEE8R5Kuw+nNiELh7zp8cfbrG1PdJpaF8uUfbXgT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVd3Qey9TYSrpgcB9yp9a5os8VsPqmCb1gCvCEQkTr28/BhvIR
	GkLUksAzBSkUYD2vm72yEMAjQUJ4F2y1ssL6laUWz/WdRXJNfMOz9AYi
X-Gm-Gg: AZFdTZdsImg1Xrm+IegAwAIZl4HgD8oncl6RoQaX/YC7nfkI03TTNif16CKlY7qhYrG
	fQ+hubMl9H3Dpd/+fDo3Yz+ixzbPAhHd0ad3Ykrs6U8pivOTG8rZ9s5Gi1FPECUTdxmnoay7WBc
	wT2ORNWzKbWkpGnfBpGOIKCdhtX4m3lAhtv+emuezPjMQ21140XAZHj81A3AHYXMIv17j1k3jqS
	jKlhrydG2PhZ8VywygnDTPeOdWB/yCFBN2xsYboJXb1W03QsfsDvYBT8uVxmuxx5KgS2RwuG7po
	KMGRMJI966bIvp2+2mLxhKP65cfYqL2HqgrmYYQKl5xFAL8a5fA9Vw2Hxya4KUIrtkfgiVtSW2S
	Jpfme5yMsXHU4cUZ84z6dEMJPQectTPW/0ZYRm89LteB+fDcEBGij/gxwOhGjikgWz4TyGvXBse
	DLiKRxTcFKRHcDNgiPvCTBXZzCxqVdJYF1jK/KGOa0TaGPaH12sftlZ74A3iooB9cjUAC1oyefx
	V3qtyFpZkaxzVUDSOXkqsW5Jz+vYdoqz6jLjiNGNYY1lOjujk4BVrYvJ62jeXYX/QYUMPUit/IG
	QUl+pKooeZyHd/PJP2eEVk+P0DWNf9nV9ETa9ZfaH21VCEAiBb9SqHyUvbg/75jPkoC3Z1Hq2r+
	b/MYKKE+QzcGZrryyWlqQv3tADrLv70q/y54rgi3OE5GMw/QJAGqIQReFmXWnCMB+DmmKC7Yf9j
	v9CvZjQjW04kUq+Q==
X-Received: by 2002:a05:6000:1869:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4e4e25a9531mr2607562f8f.3.1797070748603;
        Sat, 12 Dec 2026 02:19:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3f7dc4089sm8231829f8f.42.2026.12.12.02.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:19:07 -0800 (PST)
Date: Sat, 12 Dec 2026 13:19:04 +0300
From: Dan Carpenter <error27@gmail.com>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	a-govindraju@ti.com, rogerq@kernel.org, radhey.shyam.pandey@amd.com,
	sven@kernel.org, ethantidmore06@gmail.com,
	marian.c.rotariu@gmail.com
Subject: Re: [PATCH] usb: typec: tipd: disable polling on probe failure
Message-ID: <ax0fmBcws5hfstzR@stanley.mountain>
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>

On Sat, Dec 12, 2026 at 03:28:31AM +0000, Lingfei Cheng wrote:
> If the connect callback fails, tps6598x_probe() logs the error but
> continues with interrupt setup. In polling mode, it queues tps->wq_poll
> and then jumps to err_disconnect because ret still holds the error.
> This leaves the work queued, so tps6598x_poll_work() can run after
> devres has freed the driver data.
> 
> Call disable_delayed_work_sync() before jumping to err_disconnect to
> cancel pending work and wait for any running poll to finish. Guard the
> call with !client->irq because only polling mode initializes the work.
> 
> Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---
> 
> Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN enabled and a
> simulated I2C device. KASAN reported the use-after-free in three
> separate runs with the original driver. With the patch, probe still
> failed as expected, but KASAN produced no such report.
> 
> BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
> Read of size 8 at addr ffff8880131eb8e8 by task kworker/u8:0/13
> Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
> Call Trace:
>  __asan_load8+0x94/0x100
>  regmap_raw_read+0xa4/0x8c0
>  tps6598x_block_read+0x12b/0x200 [tps6598x]
>  tps6598x_interrupt+0xf1/0x540 [tps6598x]
>  tps6598x_poll_work+0x4a/0xc0 [tps6598x]
> 

Include this stack trace in the commit message.

You resent a fixed version of this...  My guess is Sashiko responded.
I hate that I can't see Sashiko responses without looking them up in
my browser.  :(

regards,
dan carpenter

