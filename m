Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797962837;
	b=q/aJkesAJOFsB27acZ5+Hu8gHiL9D4tqdIX+q4DEQQSmIdRNtLMVrQVDJx5gPZaepsMy
	 gguGKHdn2maut5+0ixXqCQd7moxUVm5wZ/uSLukI3nsC9X6ibWrnn3ka3cs8ao6Z+r5m/
	 NYIy1IUI3KiE4TWhLp8hEHQukXeyayRStHsYOZ4/e0jqklmmCh/c7dBhusq6OhkDwESCo
	 fKeGOx7DUivo5ZaqYf3H4yHmPprI8PjCICk1TuFCF6Oky4guF/1SiWY/YjmIvnuoFuCJE
	 siHd6JEopHmHXRBJ/S9kGI4/wjPBbu5EjMXRpqpb0JBHbg783qk1WxkSJoPx+2qpnAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=wxn9rUne12rASJ8rZBGMKuI0RWdcs6e48bVtaGKZZ18=;
	b=3bE0zGQm35uUSDhww5gC29JLysqlNRfnsxBgKBQDd4X14+MpZT4fJSCpkPKZX9k1US2C
	 JcvnpXApPMlbavbfTgyGkUeb+Vlr2hxJevhRCV4HiSvYbkyb+OGq7vo6uNbFqmi276495
	 UoHTcee/2Cc0lgpWxOYXuLAhK76GTP5OijTw9X6MKuRlOBRdbuRoVMKHr7d/nPGrtBmfc
	 V0TzN4DtnGuAzHV2sfaPs0LcONcZhPdQyS51/qx+KH5SH3VB1zi+I4KrcZtxO96A3hbDN
	 SnYOSKOBxIfSdqA+KQSAjvDoHzuRlX2WAHKtkIzgHj+KKhRGu5JG7rcxwjKx4hKsH8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnArXb4H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689E3606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnArXb4H
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56c8410f28so228813866b.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 10:07:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797962836; cv=none;
        d=google.com; s=arc-20260327;
        b=BM/PMzeH1bVvBXigaYzQqcGhcUEMfm97GDqGH2CAHpKJ8Po9Jq4XT5l4InVhUomm7J
         oOojHzHBj/qNj7TBdWolZbxzikGQbv+GxOkEp0jVqXnLbOg1mRaEKzvCRymMnGXhBSj6
         NdU7Y+p/t1Vo4lCQkxLU6KCYAU5BkfCl+adYeO6OulGRn23IApesA/YJRoTidKjIQ6QD
         ECCCWLhFeIpBekh4aYsCiAAyuvXpeR1tTK6YfEeqbj31JhBtld7AXTPCwYEfh8jzyoYR
         P3cM1UJSSlUOJpLYkkpNY2BW2MtYEkNaW7jF2N/KGCyetj/1N5bG6wr7s0KdMxdSN7Al
         Ibww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wxn9rUne12rASJ8rZBGMKuI0RWdcs6e48bVtaGKZZ18=;
        fh=VimqKRrJCN9rdcfuq5onff2+63396vNbthBTDDSyxg0=;
        b=ewNiw9hHl0nobzF/a1TuENp/0tD1GtYhSIeH9rR1CEgAyfeqgyKjkxNuHgpGYaavpp
         uwysm8rv5JhyQNk63HMysTJQrFwtYVNmxXC/ICBEuLTh5Rh8/HDEykM/5EqSVS2mvXEY
         LYUmb4etCZ1VnEuoCGGBzMw/PqrfYEbVlr4qN8YqilI4yOR09zXDfuxDsK+QK8akzk8R
         Sl8G84rIAy+bQq5Uod9N1uokZfJfPH/2nT0HHk/H4k7rsG0z+lV44YmvoLFEByMNbnpH
         kKBDA6wTsdOHuZh0gOq0g0urjSZOBw90wGecmSgFcK+x75xdyDv8uyP/1MPSSqowgsjd
         w/bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962836; x=1798567636; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wxn9rUne12rASJ8rZBGMKuI0RWdcs6e48bVtaGKZZ18=;
        b=NnArXb4HSMGbyAO5uCRftWYcw9wemkOTbb3AWWocIcna538FNywu/11ZEfPQUn2USv
         CDFUQLpVsf6KpAoZU9ZxgVD9kxz9LBRGsPm9e80RO4GQUhpXkyJoNwDmrulw+n9LWsYa
         225sBeozeH0r2vca4SEHvsZZQGGUrziaMMwK6a7WByde8BvW3wZBxtMSDLZ/ybvMN1vY
         o1KYglXzKsMLZUQmAZONi+hv2vx3ZnfVc5ZphHsw9/VExMF1wfly9fo7j8ayMQrgE2Xe
         gRh+t+w693wZEt1llFwDc/QTHCZa4ryeHOgIARsHsvde2P0o+XeRUUP3nNG3xUQ8QVLR
         uykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962836; x=1798567636;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxn9rUne12rASJ8rZBGMKuI0RWdcs6e48bVtaGKZZ18=;
        b=Fib5i6G6kjc1BhTNMYoJS2NIWG5hcxMyAaOJ9EinYswSqBh5SaUazAKjZXwGPyB4mv
         QvbxwunM9VBd67T+N4/6wFz6Vk1V9XiuJOz3QZ5dzhXuaPH9ihwjvuZqr6w89FBsFe/Z
         aFJQ+emcSNbEGkdSwrjcvWybl9UExMtfJISSGNEZutMLIUzR1yhMRKQ4eYkzdKgo+tfA
         AX8VllGqg4uTEmVrR117vjzFGDcie565fZKwMmi8bALpfAbbm1E9QkyrxGqtDSaWCU/0
         FrzfqPQW1dx5r0dcZre9JORl5yWfV3Tn74GZKmgkwq+n+YJsmKhMwpgOO96RilLhjBR6
         HNOg==
X-Gm-Message-State: AB4q+uEslnQB+kvuUwz2eGYKueWtzN6baaWx2NktVLBW2tNdNjp8Unup
	56XPLpBCvn8mQXbIwoh5QkSZ2wO01hOqir9ipyPJn/tzhKa4MGLpE3PMQd1/bwiE64hF06DJ5HJ
	R0y0Qc63H3ZmGD9fUMxWn/m69rbEJtCvsnDz1QD0=
X-Gm-Gg: AZFdTZeZf3v4XPlqLFqet2/Ge1ai3z8XaUeLk2oXBweZbic6nS4WervDy1NLrhFXGP4
	uAhZ2fPnV8LiItyUsrT7FBFBFZp0SthHl3GNFNH3PoFKwJeXayxzrMmZ3oot1fXDVzV3d4dEqB8
	a3ENLygSpK4DjQZxl0U958RzS2h/P6d88vN2vJpQ4/epr6KpaLk/4qey+BgmAehuhcybXFDdiTD
	/ANErWIV39mF9qGdtN2I3T1Tt5trYCTtSorJ4HRokoIIViaakq/5N2YrVODU0nJfVh2TPI7SnFH
	39pzL5YttvsmDDfiqcSNjFkaD+P47I9hS/P575hUJ7/YG64Cs2XrX1qW6aPXeWaH+aADGx/M5yY
	Y9ktMoaEzfEvjjMZHeaoPcfl+fYrRpozQqtyNcVLj68iIPUMmyl4UhGsDoUUQoEzSdgkWAw1wom
	IQrA==
X-Received: by 2002:a17:907:960e:b0:c59:ac30:8d34 with SMTP id
 a640c23a62f3a-c59e126cfc1mr277703366b.9.1797962835739; Tue, 22 Dec 2026
 10:07:15 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tristen Pierson <tristen.pierson@gmail.com>
Date: Tue, 22 Dec 2026 13:07:03 -0500
X-Gm-Features: Aa3M54qLFWtz1vF6FUx4HBs58p0OjsLmivmnKrhRC0f5f6aa2yHhjppHULayoHg
Message-ID: <CAEKTbU=HF-6AGWr+pfiGk9m96pWS_hXL61V-mi7YHdBF9MM0=A@mail.gmail.com>
Subject: usbtmc: poll() never reports readable
To: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

I ran into this with an Agilent DSO5054A (0957:1785) on /dev/usbtmc1
and traced it with usbmon. If a program waits on poll() or select()
before reading, which is the normal pattern for instrument I/O, it
waits the full timeout even when the response is already there. A
blocking read() issued right after returns the response instantly. As
far as I can tell the bulk-IN URB is only submitted inside read(), so
poll() has no way to ever report the fd readable.

Repro is simple. Write *IDN? and watch both OUT transfers complete on
the wire. select() with a 3 second timeout returns not readable after
the full 3 seconds. read() immediately after returns the full ID
string at once.

The false timeout is not just an annoyance. A program that treats it
as a dead device and closes, or gets killed while the read request is
outstanding, leaves this scope with its bulk-IN endpoint halted, and
from there every transfer stalls until something issues
USBTMC_IOCTL_CLEAR. The poll behavior turns a recoverable wait into a
wedged instrument, and the application never gets the chance to learn
it needs the clear.

To be clear about scope: I am not asking for device clear on open. The
ioctl exists, session software can issue it, and we do now. This is
only about poll() never signaling readable.

Kernel is 7.2.15 (Pop!_OS build, mainline usbtmc.c). I have usbmon
traces and a small test log if anyone wants them.

Thanks,
Tristen Pierson
