Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897441;
	b=bPu88s33geJUqQA3RbzsLvO31bHFQNOlMaMb9efPBQAb5G368+ozvoLSMsQyTx2E30NM
	 RRn/+7dAVon7k8EvauN51+iBq8G049vGHWR52q+gCgVMy8CBl61PZq5JRwMK9otwqO1Jq
	 GwRTr2sSLPTDs/XFKx2ZlGMx5+vbiF8xws+pjjWUZ87KJniCLY18fZvYUzCK3Of+C3PVp
	 8ZfNEm4IxSgNYMVvx05c6MMz3usHQbf3paxRvkQIBvv+KtrkfbT3UrBW261kmQI/uoxK2
	 67eS+3bZLvn5mRTL/k+C2YZQHRu6u4z2laMrj+sxbsmNlJYE3M2Bkkpsym6Cz+Kwypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=46cpDPlHtiuj4vRpGwP8w/JRWwTCqbwmlrEpDhrAS1Q=;
	b=iyYA6NAz32CyFY3zsrRDXWmBYznlFT1KSUyFwaMlXP+6yQ8gRc6qLKT7P/rzv873TMKq
	 XLQW/8REjDO8PrN/YVDJtyT2Cw6PByLPNvmJ/2ASirEqtx1EeIaCxZdTk3shFzvk6TccX
	 EigYQ1rh0NvckYqdLvzYtwbahz5Q06q8QdzB546cOzOs8ZHMQd2X51dQHCZAEv9THccpk
	 jIDgl3aIATy3Me3UhmmaOYWNX484O4E2vHohqeFmJ0LDRobJTNrn5CDvXZs1lnLPpEVKK
	 /1YvHJjRjdu5+t0XHRWldFLrbOgulu3dPLTlwA9bEqHJg8VKcQAjQU7LFch15KyQReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF9i4hdl;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1D3606A68E
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 10:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1D3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF9i4hdl
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso4266445e9.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 02:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897440; x=1797502240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46cpDPlHtiuj4vRpGwP8w/JRWwTCqbwmlrEpDhrAS1Q=;
        b=VF9i4hdld20fxgoHeRe15pLWmR/dO0D/9jWfMuN2ol0MBbH4gf7n1G68gAo61h923t
         4sDmLj9fmhoqVxuaI7rZg5AaR+rxo6W2kS80i2XLCaFa274dVLpNxJ31DghgBJxg9FmN
         blmum5N0Vcu8yt3U+j81BwHIaMGDuhOvyxjt6dI5WOeIhepojx+7QiffNfmTyNZi0D52
         SH7JqJEU92Uj4PtQIPC2ZsQKwgHC0WgcOprugoa/ayoQ7jTtJd+5jNRqZvK/mHYBnyuG
         DpyY+JkIMa/lnN1Jw2lCuTVniwy/zc/BC+qJONAjdXeGn3q3r1OQbIbDsCLie0hOp9GD
         LxWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897440; x=1797502240;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46cpDPlHtiuj4vRpGwP8w/JRWwTCqbwmlrEpDhrAS1Q=;
        b=Vazx9hR8bI2wyXhm+1Xrd0nYFXSXHJQfWC0Ul1cNryoaN3xU7IN/JNuLQLvG/SWrBH
         AwFyvRpbBrXz68CW6SIitXPmIcHXVOyrBREWlSwETCh/1vFN1oa83fuEGRNhmMPojbJG
         m6+EL9Gf/WZn9NxT0qu6+LoVQFBXFkRKR3S3WFkgSRpsduzXkmUd/XYGNs9dsNCindQ7
         NPaXZWRFPoPu/tLxVNqASgp7SVYZo9/IesZzGCkqZJGZRL0N6MBWad1pqTCkgc4iNSlK
         dF2xj4NUKcgkcyg17BTOWZFRuTSaG2jILGdICIiqMcx4R1lnDBGxqnRoqftcy7UzIom/
         JkIg==
X-Forwarded-Encrypted: i=1; AL+hErFgJPKqxTNvi0pZeirlkLJJKfaBtCeBdxjADJjPm98+jXNxUF4GdU1ssUKl6L/l4bykhtlfLuIsvH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EcK96lRR0Kczj3d1lpnRkvov7vJdlqsRhCr4xbg6aBhAnFSAj
	PQQtcQjpJZ24ZIs0SLN8mp99NaXBny8iSue5pNfKN8D+BTG5OFVWJfLr
X-Gm-Gg: AZFdTZdMw9Nf6ftJnMiEOPx01PKiWfOL55YQ3fAEQXHR6VUGbuctGmTKtyQPq6SlZOO
	azih382uJemUUldqk4vBRjlAi41I1ZUS3q+b0t3PcGdblXi2E+feHP4wDUWcwaZ0NkLk4Bx0203
	WAJXSLo94jxGvXJbWtLKp6mJAlYnGOnJtCaezFcIpaFDEyT+p11R8xIWo2LI1VSBut7tS5gxyBz
	GDK1GVEY/M7ZgdZ8idNnGUMaJnwIRtrFW2ep16HEGjTFh4tigYrT3FnM56Tb7tB6dIFEt+ZREBq
	bIjJR650W4XYrB5Lzr4HYuUpKru9nFpys1Xg5otLAWXmi9ydL2WUMeZ82Of25C9DtSYs9+KGiRM
	/MQEbtV2VeX4ARi6aysbyNELgSNlNTJRtahrNdb3MfNHqVFI8vqrTdRV3upXQmZ1TGYYtTjgkFb
	Z5w1Iv4KIBXM8lxGQYiCMNTEdB68V8qs/+f1MrYexTVkL4NA0whwYaB2HmrTkCVM3x4OfO7PGQi
	bfChen3u9ruBrtyE52aMXXeOzfDvblhy8YZ0bazkn/LVGtB62ZtPq/ZNP7jc/S3P6arIMB+26IT
	RHC7twYu3DFftxfifna8yqKGxccKCVD7uDs38hd6eiTSAfwq7EKgONgOWbRFRA==
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr100701415e9.22.1796897439771;
        Thu, 10 Dec 2026 02:10:39 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm50965725e9.11.2026.12.10.02.10.38
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 10 Dec 2026 02:10:39 -0800 (PST)
Date: Thu, 10 Dec 2026 11:10:39 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Andrew Hunter <andrew@hunter.camera>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
 linux-scsi@vger.kernel.org
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Message-ID: <20261210111039.46b22a56.michal.pecio@gmail.com>
In-Reply-To: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 15:58:30 -0500, Andrew Hunter wrote:
> Hi Oliver,
> 
> The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
> repeatedly in UAS mode during sustained reads. Roughly every 35-40
> seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
> timeout, and is recovered by a device reset. Transfers stall for ~30 s
> each time.
> 
> For disclosure, debugging and preparing this report was assisted by Claude Opus 5.5. 
> 
> Kernel: Linux davincibox 7.3.8-1.el9.elrepo.x86_64 #1 SMP PREEMPT_DYNAMIC Sun Dec 6 02:01:35 EST 2026 x86_64 x86_64 x86_64 GNU/Linux
> Host controller:  01:00.0 USB controller [0c03]: Advanced Micro Devices, Inc. [AMD] X399 Series Chipset USB 3.1 xHCI Controller [1022:43ba] (rev 02)]
> Link: SuperSpeed Plus Gen 2x1 (10 Gbps), rear port, no hub
> 
> Tested:
> - Reproduces with a Thunderbolt 4 cable and with a plain USB-C 10 Gbps
> cable
> - Reproduces with dd if=/dev/sdq of=/dev/null bs=4M status=progress
> - Lowering max_sectors_kb to 128 or 64 did not help
> - usb-storage.quirks=11b0:a019:u (IGNORE_UAS) fixes it:
> no aborts or resets, steady 300-500 MB/s.

Hi,

Do you see any new output after running

echo 'func handle_tx_event +p' >/proc/dynamic_debug/control
echo 'func handle_transferless_tx_event +p' >/proc/dynamic_debug/control

and triggering the issue again?

Also, I recall seeing a patch adding a quirk that limits the number
of concurrent operations submitted to the device, which helped with
some devices. But it seems not to be in mainline yet.

Regards,
Michal
