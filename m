Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183131;
	b=e8xDg9rG36/K1MChs1yp3oX5BxCHDYb3jL70+tnr3lGLSMBClg75EVqlKBSnKtRzkFwz
	 xnzxhPSMTlZfQnPRsR9yzKx/hSgE6Gg7UGknUF1udFzxRpu/IE8VWp8CZHB4M3NlRlk0e
	 vvxAKAF5kzw1TB697RGLNsq/GLpK6ek46rLCZxe0Uwcnp1Q/vhPagViRk3KKCPCEVEZEe
	 u7zV3+aJi/4MIwPF10wGbIAuFrI2kqXBBKaG1HsLamFti6cs01NuQIN2/QLUiz9XOwSUQ
	 nlI/2fWkP4IlecKbDEAk0mYVoZxhGuIWo/12DtpW4vl8Nz6svgi4tMAtg5SlS/uz10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
	b=IecTrPALA45MyCuNEADfAKyRVij9GI9u04p0qoGJAhb5/eIr6lXZqbjhOVuVA0jul2Ll
	 kLg4BI+Ss2nQd4To7vC0Ud4xX0JU+jTmdTW2VlRHU8//n2xq0PJrAeLO7xS5muWhF/tAT
	 LujTfD6seDhDSdvPUt01Tmb3MI7TGpZba/XhyaV5MlwwkviSgRTulOp6EsO/iMW2pXEpP
	 YEzqnqa9jfd0Ii7cmdL237AdePS+sWDW8Vj+41P0QYy/4vctwE8+oUYukPfnPZdSBKmiN
	 Evd30hORfhIonQlV/CqgekopoJeRRJNuPGzgySo8LIbqxTsugT5wDUyFEuGz+6ja5EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptve9VAe;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E3B606A32C
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 07:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E3B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptve9VAe
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso6096800eec.0
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 23:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183130; x=1798787930; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
        b=Ptve9VAeLrL93nAEMrUxikG9uIpuV1L2UV1P/A0ZqKHrHxQhYu6R1TaUIpfpqKa4W4
         nRQXrJLhfUTdLbt+7jsK6wnwlxUmNLsvR53hgrgfwNRTswAEFyqb9bO04HO0um4YZ7ZL
         2hDjoBCwAaFr/DaWnkBfrT16d08QV0K8fc0r3Q0AWQ9nlU96m3wAXd4CvYE9V1CcsF5V
         qEdBytf/qieW2c0X7bBQsqS6VkYKYttSmAYAFlPjmyyYfBhYKxlNJIWZnfJCveCeTWWq
         j6Ih60/G9c/4DgdlcFBRvEgRt3CRHBOtfgUi2NB3L5mqV1wUmq2d6/PvYdaxb0Lb7h+q
         2EKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183130; x=1798787930;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
        b=f4pkmuL4w4UU3O3fvXZjZpRgjNhWBeNhH2+khkVJz8xKZU4O2lxeyPc3HYOqHuyu2+
         uqvTUvS6BJdtvkpA/+UjGpckC5xf+k6oClVI4d1/PQOeoQq3aLU70kuLluTNI+QnS3LD
         v/ZNkxqc6cULtKgBIYr8/E8ZTDy1Dp8qSoyrwUHKM1w2KdvmTUqVoOn7iFji2osEAv6u
         qWtJ4p7BgMnjkkXC9kX9uxrDMorz4isJLO/+Iz6DSzfpogff62CgTEAX2AwdCjM0F3k4
         ctr2dbKq5bNO3yURj1TjQo9gV8UpZ9IizSP7QEERoRH2utjv5rTkeI9SaxZAVWDRqKHF
         6ZAg==
X-Forwarded-Encrypted: i=1; AL+hErH6gsLhgH/0BlRXkQBlw1LQmaEHGrdYM0vH5oEx+PTpkDveUxs6KCU4msCX3QK3AuXyyDS7/t2L+AM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9XW+4IH/DDlqQcEV1Aa5mBHNzlLioGAC56znCPsaPOetzXJdF
	z3LMnkRaLM5Gwf7xlIARGPN3ti6D0v63/2JLP4I9L2HzYGCZ/zofjeQF
X-Gm-Gg: AZFdTZdkcey/4jk5IkxFVPCRSq//Zi/EcRh7h7M5ELU/ZwToG5EUMUKcs4LKnhbTB+b
	adEnj0fy5nsKvVHk4obtK2lotYGQnurc094ZgnCarBjKvDzKndTjQvU6wOS5WDoA1uYKDf3ig7d
	QtsCgG7kQ/E8r5LZzQi0+IRAZf+ujkOoVOR9aDzN/xokNVo9EAcCGLO3UZdyDIxhwS893jbsp1v
	fdtm5GniJUydRI9MrnR6yANuGnHbAI9/AMNRav+N5hNJS0yJ2VbWH7hBtNZt1TCzarxBLTGq4G8
	BVQsFemTIvoc7puIcZtXAY0smq7FLJslwzCVV8zkEHjWzfbt8LMfO1xrJ1RhNukGd5nL44k8yFM
	bwtELFExUZ/xUI1G23R9qp4lgGBDv1j+etuQ0be13fl8b1MtRNchLmNoxWNMAkBqDZZl9PRKZgL
	B3fJ8arLL1YHMsWaMcY2aXDkdYbMz6hneSfAhwwj19BOrZfj+2iZKIZCHfX29db6CFdxQTLZxpy
	B6/JVKpLBJhUlX7Z1IPZ5VsF6vH+XDJ2B9R9VQYNSyunqtRaTr8qmkMCY5TU1i8ytPiIMXHNLT1
	haCW/5cWEcM1fUPGwYdqUqlftL8Hlkl7H2mohbQMyhlEfDJShDD7rnK0lzStzHynR9PfDkA5k5E
	wrj1ag7kHuOfkqw00lTUSFkWXtXg2McXQbcKpfllNucLo
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr14606943eec.28.1798183130349;
        Thu, 24 Dec 2026 23:18:50 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm12438174eec.2.2026.12.24.23.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:18:49 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
Date: Fri, 25 Dec 2026 15:18:30 +0800
Message-ID: <179818311077.1313681.13179927149265891617@gmail.com>
In-Reply-To: <179808258570.179043.2382539598652810530@kernel.org>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
 <179808258570.179043.2382539598652810530@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the review.  This v2 patch has been superseded by v3 [1]:

  [1] https://lore.kernel.org/all/20261222084816.1993819-1-shunsheng1218@gmail.com/

Summary of the concrete changes made in v3:

> - [High] The new drain of orphaned dev->done skbs can hit a kernel BUG on
>   a FLAG_AVOID_UNLINK_URBS (aqc111) device.

Addressed in v3 patch 1/3 ("net: usb: usbnet: avoid resetting BQL queue
for FLAG_AVOID_UNLINK_URBS"), which skips netdev_reset_queue() in
usbnet_stop() when usbnet_terminate_urbs() did not run and in
usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the
AX88179A-family driver).

> - [Low] This Cc: stable patch bundles many independent fixes and
>   behaviour changes into one commit under a single Fixes: 04e906839a05...
> - [Low] The commit message and the usbnet_disconnect() code do not match...
> - [Low] The new close-path gating in rx_complete() and tx_complete() is a
>   lockless flag check that is not atomic with the timer arm...

Addressed in v3:
- Split the series into three commits: 1/3 BQL reset fix
  (Fixes: 7ff14c52049e), 2/3 EVENT_UNPLUG preservation and gating
  (Fixes: 04e906839a05), and 3/3 disconnect teardown cleanup
  (Fixes: 04e906839a05).
- Updated the patch 3/3 commit message to match the exact post-unbind
  cancel_work_sync() calls (kevent and bh_work only) and document
  netif_device_detach() and usbnet_purge_paused_rxq().
- Clarified in patch 2/3 that defer_bh() still queues bh_work for
  completing URBs and that full teardown synchronization relies on URB
  termination and work/timer cancellation ordering.

> - [Low] Point 3 of the commit message says that for
>   FLAG_AVOID_UNLINK_URBS drivers, 'bulk URBs ... can remain active'...

v3 removed the soft_unbind mention and replaced it with the in-tree
two-interface CDC status-endpoint case.  For single-interface
FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the AX88179A-family driver),
USB core flushes the interface's endpoints in usb_unbind_interface()
before ->disconnect(), so the down-state usbnet_terminate_urbs() call
in usbnet_disconnect() primarily drains orphaned or just-completed skbs
on dev->done and ensures bh_work cannot outlive free_netdev().  I will
wait for v3 review feedback and, if a v4 respin is needed, tighten that
commit-message phrasing and revisit Fixes: attribution for the
pre-04e906839a05 teardown pieces in patch 3/3 together with any review
comments.

Thanks,
Yaohan
