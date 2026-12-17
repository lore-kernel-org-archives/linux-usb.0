Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506029;
	b=IzbV3ON71dP9KvcRH7sqh+qlCvBUVJoibjHbYSK2r3ZZD8O3F7pK9c0HjWGLIF58P9+s
	 jJFoqXDPWqPrSz875sEwQnk+KKC/cjTz6mxBsQSuvCOouN1pc/cJ3jVX703GGDuJfX4P2
	 l5EBT9iFRXM8Oloy3rt2uhRP3uiaH9hiVgZz6FdpH4cvEhj9vCKYQncbmMCZaOkfwdJfx
	 t+w80x0Qkb/PI4kXqmalGn9y0nA5gV7dNrnbVMgK7FhcoZm+CCnphuXV21dFZsX4JaroU
	 JkkUUE0hhgBfxn3PUESOxp5X/FhT58y7ySOOkIHPadHOKHMAi1NKTW1d5ydeE5EiTGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
	b=P19UT/Cu9NfflnV4A2z66dRO3Z6FGNIEbwMcqh0a8nuLe8kq7iis011TxJr/AiSnsOh+
	 /lZp97wxFypWwFH0ujnzL7gR9gvqguNlhxpaSVIlCa2bniZrwDedcoIlVWCCImD99ZaXy
	 9UVpri3Pem+1/Hl2SdnE/0DIPgpuApFc1TEniIG+YPMZeOKnv/fXQrIvcsHNVW/2Wlg6/
	 toqvEFlXYamgrW9DJVeAh6yNKohj9qI/StwUc38+aVNmeaPhC6UKBIyesEIGIdVaEtRZh
	 N6WTz16oFbfJy/mXM4By77kEF+VvdQZL5vi3mxaYZ30tajoI1pFQg/ZZ6uHaRrwN9DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZqhzA4k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685ED606A68A
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685ED606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZqhzA4k
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94960131b30so67478785a.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:13:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506028; cv=none;
        d=google.com; s=arc-20260327;
        b=T/bVjvtYNwqbB9Ma4H04I5be2sOVndOjJYXw5QvnpChAEMPeadag88Vu/NctpTDifg
         Ky6y7FlvaaScUfDWfb0BC20gK74+x5AvzWj7wtL5TsB9l/B668v53EFt2aLUDufDA/78
         cErKZVJbfX081lf6/vfEJhANgW3MKnk+r68IlND0en4PL4j/uR03NRkwX9P/H4HFDsYG
         UKbi6DX4SWnG64ZGhMzTtZZ0R42G/pZ+qywKumiI/uQLJVQEgtFTt+0EvI0E8FCFv5q6
         0nEnjBrACy+wprlAERKjj39GK9pb785HQnipsLXLS/hLl3MQSCte1YBEU/rLWz9bQsdR
         XleA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
        fh=7Hn2cXL25EdNEUnAzrgWsoVjFGiVTQvURWVgLWnZns0=;
        b=AGlZYQ6LIeS8VuHIVpiFvZo9A4U1XTF4JA0vEmJg6+k/DQocmMA6cuDHvTCe2S6elh
         1zfbh4CiHGZ/4vroEZfme8Pttrt+rOnVMyWWxIweL/wnmk6UQrppRP6PcC6Cp8jvChvy
         9KEtrpXTYk8BauVZuPNiHx5tuB7D7/80N1tDWrnpS4pGrQUc9oXYBJ1Nmqn0nF+Nqsts
         Rj1EsQQY9eSux6FqSuLy8XouuBvX60LiwN6v8LxmWcE91v9LNF8PeZFPhuE7BPvUSrNn
         csLoJjm9UgwQkgzZOX9R2C9016B/TKnxcBbryX3bg1WAPtrORHNWiTOvOkXmosSzXuwL
         ZPVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506028; x=1798110828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
        b=eZqhzA4k6F8I0LMMaII2OikHlXo7G2UmX6m1bmJdiegIA1G0HKfiSrey/7AHycwcdh
         viCLUP998AJtbPz+9/IBbQZJ8hK9SH/uD6xVNrldOM8RsZ+APaW7dka+0KI0oDt97x8o
         Jd2av5QGKpkgs85DeeaPc4VAXttNlkUnkgwKJvtlL2wBqDxMURm+OuFcSVVOTteAwVYI
         r8fJwrPSagpcpbJK74z+bX5RWAkUYQhJxiz6YFDS07hNTMsCOMZjc5u3XXgLb/rZykZH
         IDnlfEh9qpslwn/dmdS+WwbdyxJGpiYRCQtakFXXDvOUqPh9I/KMCddUEU4NKYZOLCMf
         J+1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506028; x=1798110828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
        b=fu0TbvJ6DNmhq6yckjJZM4d4TZFSiZNgaTWxR0SggBC2p5o46od/1MOqxxi15OpoPr
         0qMEX/nVSwjA6bWBgW1Y1gnPidLc/zPdA6dAEWixH7yEsJyzgNZFWWVaXWUWHIaUF0EC
         0xzgH4k28XUKedxYT+hs8jgXTY/pFPVSxlMfp71f9jqdAAIsdkEJqWg71vHJe4H25imR
         uH9F0ZkQ9hNe6s9uKGaSWjQ4mmo99rdOYdwzMxEYkmKNsj5jgcx7k09BTEZCoeO8V+FC
         WNi8XA2449wbtHI7zEGS1S/aoHnZbG5mKJmIm9jabppObnPwSN5lnGCYol1mJ2wnG6Q+
         FqMg==
X-Gm-Message-State: AB4q+uE3YCPDghp9WjbZsigrXUcn96U6aJr7iTyt52erX/V5JEZzF2n+
	YucjZ0ehmjf4lCBJgi+DSXJ1LspfPz/5v8u9EUS/OpAVIV9HrauxQmmbB33Nns9N/esYLE/dbbr
	XjL/7mlcpwKO6Zr/cAsgbIvZRyk8lgC8=
X-Gm-Gg: AZFdTZfZOZcmtY0uDWmuLNU6RdpR/5miqfOoY7B/zkFx91YVFqe+H4jddQ5DnfbUvct
	xWQEkKvYIu1HZXRNY0BumG00gwxz1kk2k1u15oR4LbkOpqnFOBfO5Vb5O4IjQylWziK1MEzZJUQ
	Jr+ort/eAdWSTSUthOV46mWdx7Z0iPNEoclP9q6RaPNdLyHtTcQR7bXQw5uV4AXXiSuj7ivkUEF
	Co9g0OJ8ccbWtsQrhFlWAhwMbbsbVT3DBsL42upNuzXP3gFkDlECvuTqCZW7/ttw+dHH1SF3WpY
	w3UgQX0YQ2cEGHB2ZaVaaEirWTEcHXoSFDMc71lFEdyXZIfkZNkQN/RnWucFjcxbf6gQujWwZnX
	k5DHUDehJ3Kt2BZdAT3E5cTwSeRoy1lzDli6yXezQLXpArY3+76gvXQZ4ig==
X-Received: by 2002:a05:620a:7083:b0:94c:6de2:7827 with SMTP id
 af79cd13be357-94f12c9f3c3mr224699985a.81.1797506028210; Thu, 17 Dec 2026
 03:13:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 06:13:46 -0500
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CA+ycdsQXYY-2C21e_V0hXZJ=xZ76eWx-mtsgHcu6xZXwrKBFEw@mail.gmail.com>
References: <CA+ycdsQXYY-2C21e_V0hXZJ=xZ76eWx-mtsgHcu6xZXwrKBFEw@mail.gmail.com>
From: Tasos Kozis <tasoskozis@gmail.com>
Date: Thu, 17 Dec 2026 06:13:46 -0500
X-Gm-Features: Aa3M54o8AvLAXOxtR21XZ3A0OxK2JVC-67K3FWT6PcaIKIptCmynztS_jepO3tc
Message-ID: <CA+ycdsTxa_PunWpL+QuqSJ_20j8K9wOUtohjj1SwWsg1cS9m7Q@mail.gmail.com>
Subject: Re: [BUG follow-up] CH340G bulk-IN -EPIPE: successful local RX
 recovery on Raspberry Pi 4
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Johan,

A friendly follow-up on my December 5 and 7 reports. The CH340G
bulk-IN STALL (-EPIPE) is still occurring on my Raspberry Pi 4
(6.18.65+rpt-rpi-v8, 115200 baud).

After approximately 12 days of running the experimental rxfix-0.1
module, the counters on December 17 are:

    stalls=3D14
    clear_attempts=3D9
    clear_failures=3D0
    restart_submissions=3D9
    submit_failures=3D0
    data_recoveries=3D7
    pending=3D0 awaiting_data=3D0 exhausted=3D0

Seven recovery episodes recorded new RX data. In the latest incident,
the userspace watchdog restarted the bridge after waiting 20 seconds,
six seconds before the next expected 30-second ESP32 heartbeat. The
next heartbeat had a consecutive sequence number and the ESP32 did not
reset. I have increased the watchdog's grace period to 35 seconds to
avoid prematurely interrupting recovery; this change has not yet been
validated against a new incident.

The initial STALL cause remains unknown, and these results are from
one physical setup with an experimental local module.

Could you please advise whether upstream generic bulk-IN STALL
recovery work is progressing, and whether a supported fix and stable
backport may be considered? I can provide the local source diff and
diagnostic traces if useful.

Thank you for your time.

Best regards,
Tasos Kozis

On Sun, 06 Dec 2026 23:55:22 -0800, Tasos Kozis <tasoskozis@gmail.com> wrot=
e:
> Hello,
>
> Following up on my December 5 report about recurring CH340G bulk-IN STALL=
s on Raspberry Pi 4 (Linux 6.18.65+rpt-rpi-v8, 1a86:7523, endpoint 0x82), I=
 now have hardware test results from a locally built, AI-assisted experimen=
tal ch341 module (rxfix-0.1).
>
> The local approach is scoped to the selected CH340G and uses a delayed wo=
rker, RX URB poisoning, usb_clear_halt(), unpoisoning and RX resubmission, =
with bounded retries and lifecycle synchronization. The original error logg=
ing is retained.
>
> As of December 7 at 09:52 EET:
>
> stalls=3D5
> clear_attempts=3D3
> clear_failures=3D0
> restart_submissions=3D3
> submit_failures=3D0
> data_recoveries=3D3
> pending=3D0 awaiting_data=3D0 exhausted=3D0
>
> The data_recoveries counter requires receipt of new non-empty RX data. At=
 the first observed recovery, the userspace bridge remained active with its=
 original December 5 08:30:03 start timestamp; no service restart occurred =
during that incident. The bridge currently reports receiving data.
>
> These are preliminary results from one physical setup, not proof of the c=
ause of the initial STALL, comprehensive safety validation, or a proposed u=
pstream-ready patch. The STALLs still occur.
>
> Would this evidence be useful for the upstream bulk-IN recovery work disc=
ussed in September 2026? I would be happy to provide the local source diff =
and test material for review if useful. I would appreciate guidance on a su=
pported upstream solution and possible stable backport.
>
> Thank you.
