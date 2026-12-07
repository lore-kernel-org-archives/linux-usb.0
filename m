Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796678834;
	b=S035BfK0ZRM/bsblHO9HR1HhbFauMEohs0I1ZG1ZdZmwb2aGX4zABxODPRKSn+z6/P6y
	 tJCCpXpCBSPgkNS/WdglhD/JPTd/LkemGS3hH077JwJbQAC17VX3547KsSXCGUF/uJXCc
	 a4o78Kl9XVb31JmgVBAISaZfswxnPNRYI1GydXI1NyDO6Ogo5EEXDvnkWkrntS37sEuMA
	 8WcGbZjS4RklhGtAj2C6fXUlp3DNryYr2t/jM/rTS8ToOpRMhu/ad2apC7VRnvDpKh14m
	 rlzupfqaHnIMSjXzDB13N5bxyNrTvcSZhLN/rIsVbKsHE89TRXbLFe9tI8lzrKofJWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
	b=SSAeBa6E5I7aGL1wEjDX4+oEglil/Gg87Qloz/ywY/KjkMDTAsZdojkysAmsbJsvAVw3
	 G8GOkSP9uSROLbqXF5nrFwtO3P9AZT9A4lpul5k+sBvJcUJmS+UVTxJHusvLg38Oge+iU
	 kHlOBIpuMw1Yi0BgKGMUVxVKTwkoMrhTKft8wDxKBsT38rI74kTqRvCvm3aD7UjYa+pnO
	 xi2Kspk4kb9Y9j+PUJjxbaA9Zswdjyw32eMCehxxWNsh0Rwh87rvZqXYBpJGAItf68uOW
	 gF3/3j5/mejmW5vBZmxzOH7oyNQ8sA3IKw7tm3peXObNuK1QEFyD/uqa/kDF7liDc0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX8oiDLW;
	arc=fail smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4D8606A32D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX8oiDLW
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d18b2fdfso29084366d6.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 13:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678833; cv=none;
        d=google.com; s=arc-20260327;
        b=otw0eViwBRnfrJkT8toaNupV+/xnZlIxC8145z6mVs/coUv9ADrpRl0lVrPiwZafmc
         lG88JcU4X7vCV39FK1pGyuHrk2zgTvULUdMdO5lx6ykv5CAeRU4loFIOR2Ube5JhEVkh
         AX7uGsVnOg3xcs8QDWmvso25KZhJciOEOAQU8P5pvRwgyFPRKKdc8RDCW8ERgRNgATlB
         Rw6DAafpYLJSXJm8z98bOFmBBAkaZBt17juqF9BmpM98G35JXEHMReIrkr8/ax7Nta+c
         CZBebib/iGRe9VJ5xND2ggq06yENVj98VmodufUK3hZI3wtUb4VarHDxBt4S98iwtl1c
         tAbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        fh=8nWonvdU/k0e/zNtP1UpmJHQ+Q55x2AbRJ4BsvQkanA=;
        b=W3vDYY8Z2gRKJuY5cws9MeyQ5uB5qI6W5kwYj0ibXohtdh3q0QTqjwuyyxB4E1z9Vh
         cJJyeQnBeW0e2VxRtPYSWe5BNOSRhIMfVrKPzuzmFYSPuZco0ATeqP6974m6t7rVViXC
         nBHBYbvjvnBHYIhLq6DhR3DR3TaQE7ZcEYxvqi///0pGJc4v7KLArreLTvxXtSlGNJN5
         aV7w2EUvP2SsK8n4sVh/s6YDLGrLdjHmAV8rL1PsNG+lcBu5fg0DCObPClGKWJ5f5f58
         pBMLc6mLCJMS8jZaMPdzqMidQCQw870QipY/WupWs1T/E+puajm3W+boQFGNAMnyPAID
         XgCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678833; x=1797283633; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        b=vX8oiDLWMoqsihI5ZXXYOXLytHEUz/I3lplFdrIUyO2dOCzGu5K1dEzEOsLLdLsRyK
         HNtkNscwrptfhgcnK4bt3tVKW9rD2creVUWDmGHd5ayfRWDwGph/rYttKhkoKCCsfZHI
         MDq3tdU2aVLE2mmWAz+FH0W2KsouvwDOfJ7njisqeDWdXgAzVitgoUXNQzBw83iQEqO2
         EaZuQ1LYh41CCEARsiQo/I5GkN9V3H9uEPHCF7l3EdaBdpfifi3cwAfaAh5uzUXqZ0bg
         /4uA8NcpbiNKICjov1HrhcTWiJAsxBlxQZBbSQ4GferjnBKqCF84xtAEp9CZXF9bncO3
         ThTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678833; x=1797283633;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        b=IAfyNlA/1PPriBpvrLK3KWu/Rk0Cq9n5sTheHi3kizn6APDPTYRpl8dQC2mlK0t4Fk
         spMya6phre5JlcQTQZQhZcUs7g30CNLq198QqZUcChiayRuLm8Aorb4DiZGdxxQBKQo4
         qUbqOk9aRnklL9WQic+UB7LlspQ5QKoJnkEmtYjlEbJAYehE0WaAQ44YBBUkkryhcY/6
         JrsWF7MoLFKxgR6xke8jD3bcRXsnL5xiIiYGyzOjHJozcI65f+Mi8fgR8omcCE/2ycFl
         eQghDrCN6OjehgS7o7UYHUqi+wlapH+8ZAWP2YzyPq2nxdQli//T0OSjwdiE3O7IbgHx
         xtYg==
X-Gm-Message-State: AB4q+uEYVEtyEnYAwD4P1YbWRB9v4LdcbXDkHA8msFYMUABYWki+SNLI
	EPmJmYucYFZW2rW3Zj0R74+Rj/O4ovhrgI+5wAubwFrSDNGmYB/jXacK6bRuM3XQJpYKHvFrDR/
	//zy9a8LKk57cyoZlmz8OsO9NFjfGhwLkdVze35vleQ==
X-Gm-Gg: AZFdTZf65kdL/KRdBfx2jIiWxDDt3Np94W6mZ632Kz3Uh2/FZM3MUYdo7UZO+J0Deme
	/kGc3s68vHQKVdi7hPAAc5/6xSeqQre5pSBscu5ELnI/WZSO7LW9NJ9s3tBO88W+ozJV64V0kUF
	ZQC8i9mnGzQtTs5P/7i4A9yoMNgALYa44grilcpEGOawBXF5itKZzevE8Te26Qcf8i6z7y0Qq/G
	9tJTPld6V3IQ3gFPW7oYDwxpWhonJNswFDKkitPXZC8Y3LTASf7Q7i8ErNAvI1pd+esylBkQzac
	CxCeND0KQ0p9GFABzEkfCY4WxT6OH+Tb2N3eO3RTBhyIttd4H5Jeob0KI9aAYI5RNJllQuInEEe
	j/7kM5MIro/mmYrGK57buS0II+A3om8AeTTT4MnghGoHMpLUlazOmmt9nSJj3oExloCrPM3mdaZ
	gzOWYtSkobokjoyfXeWRHBQ4FDg+DTetO18mpKZbac9zLFTISfcK6JSRPkUIIvtXfAAnEeVDjoy
	cqh1ajDgeIk3TP/OSGKY1Xt25+frpjsSbDSLdCV1KxDlRtMVDDcKiZBiA==
X-Received: by 2002:a05:6214:5905:b0:921:a6be:8f56 with SMTP id
 6a1803df08f44-921e26a431cmr159267586d6.57.1796678832701; Mon, 07 Dec 2026
 13:27:12 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207194052.24897-1-ms1qaz@gmail.com> <20261207194052.24897-3-ms1qaz@gmail.com>
 <sashiko-outbox-255057@kernel.org>
In-Reply-To: <sashiko-outbox-255057@kernel.org>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 7 Dec 2026 22:27:01 +0100
X-Gm-Features: Aa3M54rhJpVgBHA7D7TrJhPDjdWqkhF2KOGjkmQF4GD3z_Exn5889TCTxba_Ce8
Message-ID: <CAJVRaEVvRbZX-KJdwN6QBA6GbzLsxyLduNe4aAFk6se72BnGcw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] USB: serial: unlink read urbs before killing them
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> Can already-completed read urbs be resubmitted during the usb_unlink_urb()
> loop in usb_serial_generic_close() and usb_serial_port_poison_urbs(),
> forcing usb_kill_urb() or usb_poison_urb() to cancel them serially?

They can, but I couldn't make it happen. With a CH340 receiving
continuously at 921600 baud and the port read until it was closed,
usb_serial_generic_close() took 1.0 ms (1.05 ms max) over 60 closes on
OHCI, where a single urb cancelled on its own would add a 1 ms frame,
and 0.5 ms (1.2 ms max) on xHCI. Blocking the urbs first gave the same
times.

I'll still block the read urbs before the unlink loop in v3, as
usb_sg_cancel() does, so that none can be resubmitted in between.

Mateusz
