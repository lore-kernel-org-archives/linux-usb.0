Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794702;
	b=o8EMqqp9cDlraKJt4IUYOyyyJpn15lsW06p+krasa+A+4jRmjAn4yDOSRI5dJ3ghNxm4
	 nHZcAi8qtXM+rN4rrnU/x0Cqmvu/Rgm1hDrL9pVYd0ZClIfpr3dknPRZOtLrA6+VP645T
	 B/ic2kYiXjXfPfe40RvAvQ28zy4tNIfoFx25eWLJtRq8zD+cYmVJiL/8U1zgRjcsy2Peb
	 2YJiOdozhE62pL9kofEPAZYGu+u0qWXO63JTWEsh8RD6lUucZyhKWMu1kwFpxJMPDyvKw
	 fVxwU1OfqUIb+A1d62VtSL4WNLvtyS5XDe5sR/ve2idg4bUtUEI3DqCBebrqLGjT7IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qougZijEDKKpBrXvtxOvd1VJ9Ah4zwCa1UDD33s3U3w=;
	b=UgZsAcdC3ZlTMi1eM7hUV3tH+gdLEJoKO9HnXymZEc/p+MI94Vos3hkLED4iDoGRSg5o
	 JSdO2eqnQd2VrBS/HePwrti9WCqDUSdF02AEEXbbzXZJoh1oFwVankEPFtgrUfJWHkFq8
	 BM1rAGp/CiL1DxGPWSNMfbujCsJaB1EwVUUidv+f+a7li00rpwpkLjpCWhnDAZ29Nxn/M
	 cSKXgvFMvshWKfeLZgHlZJt+rnvT9n6TdoJ+IpdZvMAUX+OBQLhfxzrTXL1OWWfKaPxbM
	 Uk/LAFKJf9tlkJBFx+Isk54Zc7JyO54Bx88OcWbop9o82Fyjg3pRLQVXCqA+Avlij+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGu3begj;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CEB606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 19:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGu3begj
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so21302725e9.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 11:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794700; x=1798399500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qougZijEDKKpBrXvtxOvd1VJ9Ah4zwCa1UDD33s3U3w=;
        b=UGu3begjtjChRiSlnd6Rl8lO3a+vVVj24u2eGxTZLCKWD0lkIRGMyrd5z0WITa/Noz
         Ts9j5K4/HxmJb9PGn7fEpHb9x+YH1i1mCRpYCCjOvr7CLGwBUmbH7ut/aTu9OGsl032M
         k8X+pC6E0K0UaxJZcgObee6+zUrqz5jZHzDxzqzlVvwLI7siBFglL5CmII8AQMoruWWI
         J4NMc5tTbfXhEdYuoqbLJ/fjN9wt1yjcCs/Xs87YbdtSQZ67zWWsB27S0OWrgnk1Iz5v
         s1v4/iMkrESJNTmPuQjyBpDQoyb+j6fKeNkyrqWGYWU0+FDo45qRHORKfhEopvRhhsF7
         y6fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794700; x=1798399500;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qougZijEDKKpBrXvtxOvd1VJ9Ah4zwCa1UDD33s3U3w=;
        b=cjb3/S+ODjEHfbGYSgL3clspQZBAtBSMBm6/cXzg+zbcbrJO+RAMGNFXdXnBCmlDr0
         +i4352SbjQdlCe3x0m3s5e97V2wOxCcQlcYt/F4tFj5+HnPaxO2k6nrSvR9oaVF1GsDn
         HIAKuYKhrlk19NyHGm7GSgrop3Sp56sL6MyJjTSdhN4CuQfkVohQsoPgZKV1hj//fMwI
         XETq4PlISBJqtZkaDYoV9SjCurTpb7MrHClfz0Bpn06ro0D4ZtpZoYCbLQ2R06hINcCd
         ZpCur3JjLMgLRYlsAiWfi3H/e6CIxnhSH0xcUGpI97wXrwjZ+JWzXVlMtUZNHqoIb/H7
         c/Xw==
X-Forwarded-Encrypted: i=1; AL+hErGD+fqoNr0Nx3u00WyyUjKMv1DQciQKbaHQFviAKwiZ20yyqtGdWUJz2EXiLpaDkRi9HlUDk0sh1og=@vger.kernel.org
X-Gm-Message-State: AB4q+uELaaCz4GXFuY89tIhMReCPKAPZ711WClxniMyAyr0QX/GUKF++
	gCDL03ef4jXEej4bhO+mHVc+zNnimWf3XQUWXUQ8vyP9glQFDxEq+vOyih/Tdq9E
X-Gm-Gg: AZFdTZc0Li2lHpXp7xkZahK9BWFvsBOwQ9t44dFbgoF0HFaWPuQVoRPOvum4c6XUwea
	q39qxSz7hrEa+4otWzMxUvp0/bAKEqGsQ47MsCVtgNIpcjQhloT5qsYfgC+kk3+97Ais2P5oMZk
	QvBCsQXfPRw/8zw+1o7VBH0xZxjo/tJ27TAMNu3c5usDcw9dBgMq2bwwlY5+nU/LsJJh+j8xQNY
	ZDYzBz6wDkVu9Xcat/apO62Ikc+4r5uGT3+C89aPu+kICSyS8yO32D34YZ7C4BRAL5GMv8wXbFK
	/NE8lJ/EtpYDwLO0lsaB6A+Kgpn5FbAcifN9rw/Y0Q06BNakHvgQeQ9/NWCl78kVH1AaJNUW87i
	JS4BmojzsR0FiHAL7M9Fk511RrVV/LV5GtU7UNHiqZMiS2Bd/Rq/x9i4Z4AuJI16Fq8OZgSsyZN
	nmatic0u4P8Y8KD2YCwBI+X8dBAq22nmpfMMwgC/JahXfMh2nYkiJ2Zc2j5b5NFDsY4tR5sV1HU
	turx0Q/McUUakakJLWWQ4B1MzUrtKgswJj8v/aNWW66OLT0WcDNL986mYra1A03XOIyTLkAsF9U
	AgkXXrx1piwMZZcFa4cz6Ax2BofgaZrnYYVajo348wsrK0dRt4E3CsqNO34xdAmQ
X-Received: by 2002:a05:600c:4e91:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdc114f46amr20158155e9.16.1797794700375;
        Sun, 20 Dec 2026 11:25:00 -0800 (PST)
Received: from foxbook (bfi180.neoplus.adsl.tpnet.pl. [83.28.46.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm6571955f8f.19.2026.12.20.11.24.59
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 11:25:00 -0800 (PST)
Date: Sun, 20 Dec 2026 20:25:08 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Markus Lindner <lindner.markus@outlook.at>
Cc: mathias.nyman@intel.com, linux-usb@vger.kernel.org,
 gregkh@linuxfoundation.org
Subject: Re: [BUG] xHCI hangs in xhci_setup_device() on AMD 1022:43ee
Message-ID: <20261220202508.3865f5e9.michal.pecio@gmail.com>
In-Reply-To: <DU0P195MB2144F7F02443EEFB61A1FCE2E1502@DU0P195MB2144.EURP195.PROD.OUTLOOK.COM>
References: <DU0P195MB2144F7F02443EEFB61A1FCE2E1502@DU0P195MB2144.EURP195.PROD.OUTLOOK.COM>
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

Hi,

On Mon, 14 Dec 2026 14:47:02 +0100, Markus Lindner wrote:
> My USB headset dongle occasionally disappears during operation
> or fails to enumerate on boot. Replugging it usually fixes this.
> 
> Hardware:
>    ASUS TUF GAMING B550M-PLUS WIFI II
>    AMD xHCI controller (1022:43ee, 0000:02:00.0)
>    Razer Barracuda X 2.4 (1532:0552), connected directly via USB-C
> 
> I tried working around this by setting:
> 
>      xhci_hcd.quirks=0x10000000000

That's XHCI_NO_SOFT_RETRY? This should be mostly harmless to apply
on any controller and it shouldn't cause the problem below, unless
a soft retry bug "protects" you from reaching a different bug.

And we have received reports that it should be applied on 1022:43ee.
Does it make any improvement for your device?

> With this parameter, I have encountered a hang on both
> 7.1.8-1~bpo13+1 and 7.3.4-1~bpo13+1 from Debian backports.
> 
> The device enumerates, but a subsequent reset fails with:
> 
>      usb 1-2: device descriptor read/64, error -71
>      usb 1-2: Device not responding to setup address.
>      usb 1-2: device not accepting address 5, error -71
>      usb 1-2: WARN: invalid context state for evaluate context command.
>      xhci_hcd 0000:02:00.0: ERROR unknown event type 2

It's probably the bug fixed by c256b5cdbd86 ("usb: xhci: Fix ep0
maxpacket update on enabled slots"), which seems to be propagating
into latest stable releases like 6.18.69 and 7.3.10 (yesterday).

On those kernels you should no longer be seeing that WARN, neither
with nor without the subsequent ERROR.

> The reset worker gets stuck in D state. Stack trace on 7.3.4:
> 
>      xhci_setup_device+0x1bb/0x610 [xhci_hcd]
>      hub_port_init+0x355/0xdf0 [usbcore]
>      usb_reset_and_verify_device+0x1ae/0x480 [usbcore]
>      usb_reset_device+0x14a/0x2e0 [usbcore]
>      __usb_queue_reset_device+0x39/0x60 [usbcore]
>      process_one_work+0x1cd/0x3c0
>      worker_thread+0x1af/0x320
>      kthread+0xe5/0x120
>      ret_from_fork+0x2bc/0x350
>      ret_from_fork_asm+0x1a/0x30
>
> On 7.1.8 the worker was still blocked after more than 20 minutes.
> 
> lsusb hangs, as does reading the product attribute of 1-2
> in sysfs (in product_show()). Replugging no longer works.
> Rebooting also hangs, requiring a REISUB.

Quite a mess.

Not entirely sure how that happened, maybe the command has been
aborted successfully and event handler hasn't noticed the missing
event and never fired the completion?

Do you have full log of this event?
Could you post it, with timestamps if possible?

Regards,
Michal
