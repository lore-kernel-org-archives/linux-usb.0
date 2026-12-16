Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431059;
	b=5JfvXjcW7u4SN2/02DX9MU0ogZl+4sQPhQcx7SK00We9MCcy8c80dW/1EOY/ETJblwjJ
	 r9LNDNn98YEqWWxAMwG2zaO23Umbqkc2EGhaJ6uKbcO5/eIrMfHuzf0D0JSYzMLvXr2O9
	 1MBxI4q8z+y1Pd7iBuWpJEOD7IJnFukbTNPMYUOzRqqWZwjBJe+MOZ4evaXX5Wxcyc57x
	 guD45Qf36abFX5xfrSXxd3ckUrDjqaCJKl4sVggRX/9iz3XnGyGaYYkMyKTKVjjRuFsHp
	 /HUMmkgvNc2oqMO1orkPxadrNo/oWkMIeRdwOIXO1r86uvyTFV6AQR1BimVMvd2EK4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
	b=JjJU11lpecHo7tc8aIegyNumGVF0CKejVrfsTNg7na9LR2ErgCw3G0YMc11K+unqM64H
	 dxgZeaq8sW2oS9KKLwq9pW6wTObuU9meZPpDR2POWfyNuTlOhsVgMjoFjSK/qIfeROgB+
	 BeZBCAYizrJ3a5szUTOMJHJh4PZQKcTYYCmBgjgKPADFJjDfElhsymNUpyRt8NOIneV1s
	 CgjVamUE14JZ12YwNO23/oddKRD2kf4kcb0LUuunRnScOOxhLGt5iQqKvkryAhFUES/gg
	 4QmctUeE3aEQvWioz7mQpAb8Z0KwzrBla8voKoemdxtSSpRzbS3TsZplCUMvf0Y3Q5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANOPG4Cb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57AA606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 14:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANOPG4Cb
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9243d1d479dso3948236d6.2
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 06:24:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431058; cv=none;
        d=google.com; s=arc-20260327;
        b=S1RFcXWXpMHLg0WkXk8xT+nWXrMWrIJA/fPcf/9tIyQaRaa+zM65nfd8tOa53LWRSf
         RhgHEtTl0sOmaASfc84et4YcyOEJUiLExxxKDPJGYwnIsBWjAbwy4nHu9+gBXuyCVYUk
         +fpya84FoW73Y6/alk4tHofP6A3272614fvJ1Lk7om5mRvEENh7SQ74kE+p5xgIbE1h6
         0IAf4ETmAZRg2cWdMWx1vB2sdBaK0npOfTvUQNdMb0zkaUFPk6BYN5Ihi056LuikwKnu
         q/C22+quEhTf3QKwhuuIziMwK0ZELcLdc/sT9g66fe/xQVFS6l4IId54awFMd+XYgq3+
         m7Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
        fh=dSML662vrev+YClse5KBHQMq8UW9GwfytUQd6p/VBaA=;
        b=oY3cgMojG7ZTJZdVMIrSEqPmwp/v3lhalFw3fMDlW69ojpIdQnpXrEZz9QtbG7MXY2
         awf7fCvOkwWzpg68QJ3llM2uKpAXT+QS1UCXmEVD1LruDNK0GOoSMTj8njnK9o8Lff3l
         1ns6/d4cJIYnimApzXEdOTacDidhW0SFzQ3FquPqpD6dFv4hUwXVW1AQn7NIs9UEvbwx
         5oWnJV40frPQIb2QiQg8TuiB8WXHbTDqaGqLKbyamNp015h9qWoHmGn+DcvaNiGluMnu
         Vv4Kj0KNplJyjhtponhaabVtVzTeH8z1uAIcYL5IunGXClGlGpk5XMIdnk25Uw2RP9yo
         eZ5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431058; x=1798035858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
        b=ANOPG4CbS29DXsV/kpHl2JXH+fsYpPH16/OqxphdOcM4X6I6h56WQ9jGJyGHetsvIj
         7usJ5Y+WusGMnKIsUVASagBtdCnS6eHKourJvz2jYyE/VPOBaUy8Okm9c+zeFwMGC94Q
         2zUiys2md3sgRhdQooNH/D2EWZFBM1KjFnVEgbirxQfbqS7krYpp3k2E+8dnYNIxzNeZ
         jEndCaP02UVKrQoufSz8ssfw5vOXwKGBurt/l82fWj2pd22RiLc8BOVlHA+mX/x4C7+A
         cV93/+AqQ3EGa6TbUCihqxeQCG4EScRs88krmV666LcRPWfWY3KX0XMDxY7260ZiDI79
         CXXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431058; x=1798035858;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kc6IaHkRBw7m176zNopg7255uAWk32oinRdFMPANTn0=;
        b=AitGycOhWwWQ3/3ifilKKMnxk0jciVBkMmCrRhC0JfyM2MCvlRoIagZ6BhmyX0QK2D
         MN72nrEkx3KlbNUl3uis7aIrSJRcOgCPJJ/Ji8NH8Nu998cGOSCnDpCUZ2ZZsUQTrm9z
         C6mv7338uk5S7Le99sHLq6BDd+v/jIPgsMPF1lXw5PMZsSl9VS7E0S1MdjOtG5RDxByf
         cUcymfILhyhTdRPGiB4MYvwoTmYcLX/muDCsPp3CewrJ6ccMiY2DCirbJAmKpR1J/4dW
         N9OtYqmNWUWU+a38NyISg6K5xLWIquegLgT3FVWKBWTMVxUswXlC0nMoWoo4b5WFHHel
         GTqw==
X-Forwarded-Encrypted: i=1; AL+hErG7+VjzAeNZirgQVFa4ob0NbMIhcGwn11rncRPQ51atAssHryb6w2JzKhRLT4rn2JTzTryntZEt0xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkVHYlyeAWyVR9VodlRJYQVUDNRnJcM/ndRisWPAdidOXXJFP8
	fu2BMXpYu+U2SCrKYdzK+zK7DR/EW9lUumr+Lh8rV4WC+mJBLNGtVvLzOgVDxXDSrtW3tFrdHX1
	AWG7D5HInizjvKnpWx991/+yyRZzkF+7uSDaGYTa0Sw==
X-Gm-Gg: AZFdTZd0QOOhaMVYyzwuwWCdOGJW5QlYcx7sjtbRoqNvEUF3mbCizjxXYNV4wPLhE52
	RU27DDMMNsZjIpbdBm+Qshvo7q4pxl6nb6f9GPik/E3WbqOFoyCnja0YIs4Z0KiWIYR0WurYWEH
	9Hi7IyO4vpttTBc5torZk12QgtWQha27tq2DondFQiNEjVbRqh9J4OcQ5VA1NHMbyKIeKQr4ZK7
	x5Xi/t/GypTWGyy4hXCDuKGFpQLx74HsbdETaDu7n37qK+BeteMckjJjW1xZKpUfaSZKacH7JW/
	Z0TG/wKCwMT0VQJUOYiPcv7YaTQSCYUoDJ18oNu/flqapExAtBq5Z8o+yHG/W/Kyn01MW0QoSHL
	rU0xU2uDCBvsOhy+dLiyHxZGwcc7pzgwOQIrl9G9kfnxLoZ5jrV4954SBZA==
X-Received: by 2002:a05:6214:634f:b0:91e:9664:6e93 with SMTP id
 6a1803df08f44-924366b4288mr34084366d6.25.1797431057617; Wed, 16 Dec 2026
 06:24:17 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dmitry Sergeevich <desmitry@gmail.com>
Date: Wed, 16 Dec 2026 19:24:04 +0500
X-Gm-Features: Aa3M54rAkSPa0zOgLYViT69-u-Of8kamJDMT3sClZUVJuM2FMFQrS6Q2RVFU6Hg
Message-ID: <CAB6ZMDxrpiidWWaRKa4C1B5rOVJCR9b1oT0YjhB-=V-GCuoyow@mail.gmail.com>
Subject: Re: cdc_ncm doesn't detect link unless ethtool is run (ASIX AX88179B)
To: Oliver Neukum <oneukum@suse.com>
Cc: WGH <da-wgh@ya.ru>, linux-usb@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This is about the report from November 2025:
https://lore.kernel.org/r/1c3f0582-4c92-41b3-a3db-5158661d4e1a@ya.ru

I see the same problem with the same chip (0b95:1790, bcdDevice 2.00),
and on my laptop the cause is USB autosuspend: the adapter is suspended
before the link comes up, and it does not wake the host when it does.

TLP enables autosuspend for this device (power/control=auto), and my
autosuspend delay is 1000 ms. I polled sysfs while replugging the
adapter. Times are relative to "register 'cdc_ncm'" in dmesg:

Autosuspend on:
  +0.7 s   control=auto, runtime_status=active, interface up, carrier=0
  +1.8 s   runtime_status=suspended, carrier=0
  ...      no change for 39 s
  +41 s    I restart NetworkManager: runtime_status=active, carrier=1

Autosuspend off (control=on), same port and cable:
  about +2 s   carrier=1, and the network comes up by itself

The device advertises remote wakeup (bmAttributes a0). It suspends and
resumes normally while the link is up.

WGH, could you check power/control and power/runtime_status of the USB
device while it is stuck in NO-CARRIER? I suspect ethtool helped in your
case because it resumed the device.

Would it make sense for usbnet to hold a runtime PM reference while the
interface is up but has no carrier? That is only an idea, I have not
tested a patch.

Kernel: 7.3.9, CachyOS build (clang, LTO). I have not tried mainline.
Workaround: USB_DENYLIST="0b95:1790" in tlp.conf.

Disclosure: an AI assistant (Claude Opus 5.5 in Claude Code) recorded and
analysed the logs and wrote this mail. I replugged the hardware and
approved the text.

Dmitry
