Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507404;
	b=wGTXo6DLraDlfP3qVDiUqYGvnPPKawk9sZRoHlcqbgeFZq0rOEWt6Y3FFHiUnzNFQok5
	 sofkmcd8s3hcQsh1Su8PpGEQH2OaSPQr62gHrBVmVv1pc+2R7V9ZpJnhHv0ctzyd+5fnv
	 Ls3tTNGNgfXWZ/Xf92IsBM5dsRB0H2nAHICpH3Hb6SSDXKro+JyTCo1mpvPi4I9rgcTjj
	 1v4e74HhhQMBJgbJu6bfHN5XO09INdGDduOlk3toK+QpIPz8pg+OfNKFUTk9spOq1S93j
	 ZVPEefgyvMLo1aMz3lmuV4ZyTOdljxUx3ExfGN6wWRzkN0vInZvDDHbtSHQUmmcl9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fhqfbKzO1+v3AhPGylMFC65t2xWn0Qr4wvqaeiPpZlY=;
	b=L4x0R9MFXQMM7BODKfNLS9LAkQHWsYxFWHT5r0SSU+UgZfN52adsJHeTS5naK3FQCIGy
	 Qmjjrf2IlcYRXogmbFDWNE/L6zcVraxFI+ywC/c1FZ1lf6yHvC7LOwvUn9UO7GfSHUdux
	 UV1XGQMrUMUJ4qm/nrT6n2CzN2loUpfl3TwCQGtxsKFBWvxVuAK9anabmpSMmEoyWkfnh
	 WkA5WOk131rTGsHLpTU8M0OCZV4ZaEfAtXubh/FMhnMEOTqJ4PgPjkioys4Fl3zjnAYqW
	 wIXzK3MFyn+DAQJ7NqMO96l5IFbovS9f0gznoBmuJufKUl1uSyMz2zjf6c0fcklD/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwDqXMAJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064A6606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwDqXMAJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso377439f8f.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507402; x=1798112202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fhqfbKzO1+v3AhPGylMFC65t2xWn0Qr4wvqaeiPpZlY=;
        b=NwDqXMAJ+FqjedH/KZZXqHMsnCgfavEAvgIqxDiDIMFdB5SZDaqtIZGM/kb0LKjx4H
         EZrKaPpHYW0quYhXqh+SfY89kPIdgfKIHeVrGY77KstnkaZog5IrEFh07b51m5snmaup
         ZIOwAMPmFeJA/tdN5E1BRDrWaIvuV5yax11EKHEpvd9LqLLNoOpnvzKcCyyZgG6mWTcK
         Fqgn1ICT2tjnK2bczZFBxPQgHCKvIshQSl6vT9cKfP7k4JkzeGzxzafU0O5roSXWA8PG
         PYpEHaSLiyLvcvkWFuhdcm3kmBK24Bpumoqnj6fVZQVgMq4WEnQWppT+nMyF5/Q8Xch6
         lkjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507402; x=1798112202;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhqfbKzO1+v3AhPGylMFC65t2xWn0Qr4wvqaeiPpZlY=;
        b=MImcxvQrjkE3VZ/ZscnMO7Lpgv1B6VMtiu0XvUmQKRrRS4Ul/dYFa8nvvEcNm0rkP8
         9D6Gbq/7vUDneBGIHl0VMxaukAOE7tiPZM1UIhySSAe53KnDuTGw1mpHncvCT6x0blxd
         RGO7jvLg+EfOSs251qLaRwqXxHNFBq6UzPUxK+lkbCiR8Rkx+oD6klRW9vT6x5kngrma
         hKTPQREWPiMHvYSrY0MLT9yzcjMJJ+UrRsABYfhA5wAl7fyiiP8tEO92je2y4Ni1vDu2
         zRbZSCU1ZiztgdItnPXa4/Iw190o2HvRI+t+gCA7hB4mcvMVRgMzOvYms5aAXl5t+N3P
         aB3A==
X-Forwarded-Encrypted: i=1; AL+hErE0i91+n1Z0T45UDvtQteLCDj/DkTIAKl02OIzUfI0R5IVAwAXWkKmQtBMlZOP7MSW0+7MfNRq8EjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqqVtTRDXclzSjJochcM4K2omATMNQtasSKj1IDXn9dtQW4o6q
	98degtro+fXTjZWTARp9HBWL4gx2BuXzzRgpTsKZ4rSB/m7jqvPM8Na8
X-Gm-Gg: AZFdTZfx3wmCrIyPoBJvraj6rQAbUgoQsimVqA1H/7ahxSXaJVSu+SmTU6zBxoMgnt5
	5BFlaXTxNW8aXKn1pGgFNHpslPGC0/iu6FSgma4/aXewSsi2O7TSwVoH4V3+nhRsKNPKD25ecSh
	5or09aJzDvG8vqADSYsItNvWVF9kbYQSK4ZIjACCADzqFoV5Ds2J3ZHaQ2cNq17YKE/idPm0t3a
	Q2uYyyrnKoq6dxh1A6/cYifyUb5seWCnAp9CmIPSVsqZB2vkMCG0SQyCSIf3KyCLRNBCMByLNAG
	20LnhSOdZL1JijdL3lFSgK1MFNPPDEndawDoVsbkzUtk1UI8wT58v4dv75NtuQsathyQl4qagBG
	vdzr6NOrJ4ANQIo++BDhjBac44d2zN8hSFll9BUV71V21nGXRK4ckcd52+/92m+qnb3l2EU1HkT
	02DCrS/ojf4+UZYaFp6PV+hToNKtFXst8BHuM2c4fliI81uQhRx7qIiw6V+aQ54s7rsdTaS8TUT
	ru9E8eJY+H8wQ6lUsnqjVF0Ws1rNQ+9+w+/8EM0WFYfkcfsk4G8N+fHeovhAZ0wkFV4D+io/2xK
	JvlFoMHTfbG1m00j5alug+f4U97VNjIBozHn+aK0dVU35pXdodKCyBJeSbPndw==
X-Received: by 2002:a05:6000:1788:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ec1eec4c6fmr3145623f8f.57.1797507402481;
        Thu, 17 Dec 2026 03:36:42 -0800 (PST)
Received: from foxbook (bfj127.neoplus.adsl.tpnet.pl. [83.28.47.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14672853f8f.29.2026.12.17.03.36.41
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 03:36:42 -0800 (PST)
Date: Thu, 17 Dec 2026 12:36:51 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: hi@yasunobu.dev
Cc: Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans de Goede
 <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Mathias
 Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS
 ASM2142
Message-ID: <20261217123651.4e17f168.michal.pecio@gmail.com>
In-Reply-To: <179750643983.7.12888382025470596695.1869163977@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
	<CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
	<20261119141956.2f320b1e.michal.pecio@gmail.com>
	<8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
	<20261122235325.3526f7bb.michal.pecio@gmail.com>
	<179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
	<20261217105429.0507d8b1.michal.pecio@gmail.com>
	<179750643983.7.12888382025470596695.1869163977@yasunobu.dev>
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

On Thu, 17 Dec 2026 11:20:34 +0000, hi@yasunobu.dev wrote:
> Hi Michal,
> 
> The hang still occurs on Linux 7.3.5.
> My November test did not reach the affected stop path: 720p30 MJPEG
> worked, but the 1080p30 modes produced no frames.
> 
> After applying the last-burst split, stopping 1080p30 YUYV with
> unmodified uvcvideo hung the controller and timed out in xhci_halt().
> The same test completed without a hang after batching the URB unlinks.

What about the Event Data patch, would that still hang?

Timing out in xhci_halt() looks like a new problem; normally I was able
to unbind xhci-hcd and bind again to restore operation. Are you forced
to reboot to recover from this?

What are the altsettings which work and hang?
(modprobe uvcvideo trace=0x400)

Regards,
Michal
