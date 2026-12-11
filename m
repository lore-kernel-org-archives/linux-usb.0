Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975422;
	b=prVs04qBcgTIUdAgtuOFFGMiF8kdwK+q7O0g88uxQNaF855lrAJKQLJ8FsA0JzSi9FNe
	 DZEBgocycmbsZYtEBkaW5CSifGmDjGtttVZPxi+NBY8bRAkp7OivM6ytg1Opk+t5Oxvpg
	 j5OiBOD+XhZdlbcVl495m4q/hCJbBv+7WPvDn0rNzXa+C8GiuRPVF7IwhaUGQg+CjulF/
	 9qzj9O2n5ojM/rLOBHX451R9wr+UhMiSS+b0noIT/onTd6VKUv56u/HKihoFQ8cdQP3b/
	 Ew+aW6+f/L1HiUN3hJv6TxZBBbIgA/CxyzC+u9FNAwgw0gN/TF1tzKUHcBcNl9ntADw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
	b=MhoTqIh+uKgLc4/SONNT6QWSwMm9lrb3ItU5cwzJrlEOghwCf/ajwu2TslpKbVhzui+h
	 24qoFay/t+rC2wMdbQh9zJ/k2YGVNstoxPTNGkDMr1guwB1UJ4sbaIewArdcuOPqLrXTg
	 r95QbT6lY7+YqNsx4PBRlA2LrgbjGcPPPfurU2eD3q1D1Tegob+Y6E1+9kq/roXZHA7LB
	 MxBLw1L20qo0UDbFJVtnOXzTc4Y+5GsL/GpUa/Y8MQFOdKadQi7TSSuQ5CmJYUAxnjIIw
	 xccSQxQUqfvA3RLN2Z5BPgT2UCYCJN2pEJq1FpHGADbnb0JhSvLuFPmGA6TOziWKRDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwcGT9wg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A8A606A331
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A8A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwcGT9wg
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4d02cee5554so233825fac.3
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 23:50:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975421; cv=none;
        d=google.com; s=arc-20260327;
        b=qVsS0GtPOpKGhyrQkqfFbxwLGVIS1FDj8fB75HAYvFByJsp+FYv0RpdktbSoAGJVFH
         1dyxvgBaeLJb7jB0uJiefxUcwCBJAsSfygTnwuwsgzqmSEJc4RbHIGL/+Q8USoNYqD4T
         s/t/11VUTZ7ZLm85BxLG0HE4M6AU/oKE04WT+Px+A7td7zv8ieMhvvC4Ic5VH39fQCMR
         PCfN2IwA1oIJvwWVIwtziaBgoJL6JQ9SjGAs7RVbHbM62SYSnCtsEchcLB/tVOlSUzQ6
         AqoIZXr4rYOf3t2oQCTxcR8oND0ats2T1Jj1MAgkyVT9YjKoxcqR087DcQNjczX4pTco
         WZhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        fh=E4c7sb81p4VoAo1hpy3U5okELKEUuPPJoBRXJ5WRZqk=;
        b=VazU9L8xgmtyI3jG79EwNgW+8IrtjRLGs8KKXs3Zu0C3qKwac+dthuaPRWeqFa2TGe
         uSlOCFAo6mffnjvM4jLor58ZMW0w35rWw8va0k+r7K1tq/XjoRCPBXbFO/Yi6HC359AQ
         icROqirLccRWRwaT613PMBdooAA5dFS9EWBkgsd/f/fNDHUhjM2lJpH4eTi0SmKPZ9vf
         oas5oS8dwIP5otreHy7syuwwFBafGMMZvODhmNEHYYepmczm2ZclJ5TDBaVuNCBFaNVg
         nsdn0nY81YWFBgjNDbU5zHz3Xc6fzANqUQo/8sxb4lY9Vfn/HYuis3ocpdjNrS7BZc3j
         ywWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975421; x=1797580221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        b=AwcGT9wgfyTvjaieZbjruA5r2qDNLhRB8DLDseNkFIABKlZ1F1iMmOmWf/VfVifMTm
         UXRC4aNS30K4klD67qnoZYR6xca6qI2rl8SukiNTSEOSj6SduS9ZmXRZJPTY/B4d7W7e
         4bR3ySY2ButnA4UYDrEOoHn7H1o2tS7SUxAOrIPlvohaVBJAxjkj4vnB0YFZ22q4QuBL
         hVPWpv5F2LYas5yHftVNlQ8QuF+fu2PyiIJ5wO6PuWf8HQ6mjhndRuxq2zQeHFioAvSn
         29p9oJ7GC5eGUC1x1mdwU6nKXG27+rb7iRl4KthKd5c9yq5n+p95/x4EU4Sbjv/s0Co6
         y0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975421; x=1797580221;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        b=2taR0a1KB36dlO6zX+Xos434T1LN6p9gHeBEI2jBlz243WU+1zqZAPie0BCZpwu31c
         eycU8PlzV1ELX8+SrtSgpAw3wMRZcPPyKupIsNSfeSrYE4dfEM7nR9TN2D82K+Q93xcr
         dweYQppJtc7Bu7AbNqkNYtN4lNaHAr1Zexf32E0wyFGQhylj33JHF5GeYETutur83TAO
         wGwBaZT1osy7ie9YWisJ8cSsMk2rLpTUFP8Nq9+YuDU+6ahO+FknuXFd8vfB0wm4S+QZ
         09cFx7ByhswAYoJUT5k0u+yP1femUzZouxSUrhVfV38oLiGuLveXUiMjKQo+EezWiK+I
         Xepw==
X-Forwarded-Encrypted: i=1; AL+hErEN0GxxL8lqfFsu2IMYrmsSsKUVCQm+OTPFNgrmfZ1RiMfF7M5qdh4VbS4hZNmareJDGt0KSa2vu6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rB8Qy1It4LYky4fdVMa30xUSxwAZUm2zWeIgqdN+pzRt4kt1o
	rQVA9SJE7hBDTJYYb9igCtQxFBpJEn4DIAnG46mo9M7acfmo2uAMBjGBtzmkqRbJsEUW/6E+D7h
	v0TClHE4gACRW/i9IFmewbw1SsWSB9vq0D0RW
X-Gm-Gg: AZFdTZfER/15wRRu6gqDnlDCc21VL6Rffwnv5kwLMW4XC7ADznxVVyU0W6POi6xAJrp
	TtwxnI5r30JUB0zt+1PYnKnGGC7NmVK9BM8WhQnjxAS+Gy5ccitAGaNio+td8jH0p7X3PeAj8Rl
	c2KV9oqTr4jThYzsOJ5tcKdPERNb1EY6MpIWZ+OePNAKgFJslzIho5b4hWVPos+7a07FXyQVFV0
	NGIaqx8O9Gkc+xS3kNKvhVUhmoVw9HsGjLKZvvp/v30bFDN/u0E8vv97hJTKEG62WTPrwbvJ5LS
	ib2EjjNoWQLaeVykkQY6Ft/AADnAczQrVUkNiiVO3J5rssmgCXhqphJvKa6+9cvQ2ncDt6dEQMC
	vRA2M8Q4oM3Ly5GwiEYvobOlkXPdSkpXhKpoH9UQ2sgznWDsgTKyR2YR6
X-Received: by 2002:a05:6871:54b:b0:4fa:7a88:27b2 with SMTP id
 586e51a60fabf-4fac61055d0mr1596544fac.60.1796975421412; Thu, 10 Dec 2026
 23:50:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 02:50:19 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 01:49:38 -0600
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Antoine Leung <leungantoine@gmail.com>
Date: Fri, 11 Dec 2026 02:50:19 -0500
X-Gm-Features: Aa3M54r6bGqjFcBebniNUfRFxi-gfXWAPktXa3Ao6osLA0Yom8P8ebB_6-Bdssg
Message-ID: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
Subject: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on 6.18.67
To: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
on the same machine.

  BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
  USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
  Subsystem     Sony [104d:90b6]

Both LTS boot entries used systemd-boot, separate kernel and initramfs
images, and the same kernel arguments. Both initramfs images were built
without the mkinitcpio kms hook. The trace arguments were

  ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon

On 6.18.67 the screen stopped at these lines, before mounting root.

  [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
  [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1

On 6.18.65 the saved kernel log shows the same PCI fixup returning and
xHCI registering its buses. The machine then reaches login.

  [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
  [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
after 103361 usecs
  [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
bus number 2

Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.

The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
7.3.7 as 2d181665cbb9. The evidence so far is from the released Arch
kernels. A single-commit revert would help confirm the cause.

#regzbot introduced: v6.18.65..v6.18.67

Thanks,
Antoine
