Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672873;
	b=cvAtJnBR8gsL84ZpswdWpbBrEmLSGArZtH1lIrj3DMDAUwPFPuQqXhTXiXKK4EXnOe0N
	 voG5N8DLNFc/Ogejn1jmu/OER1PhKDsnBbSWOmxpe68+OwAVRIWkt+6XADQtks2B8uYlq
	 8qd+W4/QbWPf7CHzre2nEhhEMrPz283hb0pLHnN5PdNJbiOKjhNR1NRRDzhgExXKur3gJ
	 HGbcSP3ua7b4hthipTaw9SR19eOoPX8KfP0gzhr8h2tn0EKMFeVR34NfSKfc8k2dXL+hw
	 q6Fv0w3OjEMM270MoC75RHoatBpXgT2zGkRKj19NJWSaUqR8bxQQl1byGvUJgMiyWRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
	b=lvDgbaSreWCaSLFQ8lf/zxN6FHVIy4gV3j3gSxUk9f24vM7z45a8Bk83+WFjKvKlvCKN
	 Tc3Hxe5nsfmv9ERRJgBeOxC6YSp88SJDSRnXGKC56c4QbZA32NPVqt747ZovdZTfiXKYD
	 UfHoQkKfQno0AShVJUC2YOprXx6+Lh7cGdXaEtynW5/4B4Ts/BnTdkjxm+8KANVFq4C25
	 JrmGfZybN/UyWLqr1onAKqteJ+5us5uBs0LtckgDMQGumarMAnDtXU6N3tVu1f0APlPV9
	 t/gx5U/JQTqbc0YmPtPbbg69imA/OM1GQAihSXnDesVzhcaBSESB4vR+oI3rERvhD6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmK7mtzo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6308606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 19:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6308606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmK7mtzo
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921ddd1c983so42634476d6.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 11:47:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672872; cv=none;
        d=google.com; s=arc-20260327;
        b=TFYgkZaZ3zW7Ow/+pDkWjRx7YjqFVOGjvU7Gy06cJhMlsRxIRrB9FJTm+kcpa6c72d
         6/XsGgfiXBli6F5KyPlHEwcuBk9zL8rmAFEjM/WJta95v3EJsAwjwjEFTRHv2/qsCdpm
         ScLLeMiyW5yLP8MNoxQeiaIy+4q3qC7HQqii7GDadUfv3Ntrl36GGhX7OAqfi+tfgJqD
         Mryfvzwag45G4Vdgq4JLkV59b5zOdxM8Nlakw8KjR/bqojR4KnMoatcp/NfglOBKqIok
         efrXG0SgatmEBTKVxg1ePWuwmOXYW832ykIyE/cOmVzsw2ePpuB387MxNxU9UJ0fOJKs
         p19g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        fh=7XL+Rh0mlD/TKIMpbXid2pQOKOLU8yqGMnUY8+L0QwM=;
        b=VfRUCYqV+QqTZ1K4/ZZds1A5ijAvpz6KlQDeIpbbFQA+2tLft2mzkamjb4O8tA+HOk
         +Yu/TrZjPcPWWJvMMOInBdIC6b9dfFXC4p8YaXs0lefmVzdVIhAHqmMIctjExlE5nCEr
         QJ7Rxi/6lyn0yo7CyprVSXz9amKD2MZZQlDOIFb9lC1ax4Ple9Ubt4hMAcy0d1kjqmUH
         0BnZ0Ql1UyYBRrCiZMcNlmCL5t+CoRStfos/rS1V8emJnAxHsKNJuhHMfAfGxXBODEXT
         ev235hEcqgd2JPQ86H7tRdwobA/B0dcz2T8svFZMzvD8DF9AABgwzV3kpwQPo+QTzsGA
         GOUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672872; x=1797277672; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        b=QmK7mtzo8NYqWCA6POpK/OBuXOhSAUmA4WzlJ1Z8aqcYFjv82HJnTHDy136QYKbH7i
         CeM0hVnqC4Cg5es/TCJ3AoJL7A/7i1cRwV9xhvzEHFogfXQ0qe+UARUeOdNUQ7rCkbh9
         +VLxljQan19/e6bEkja7P0d+CYf0woaY16DIqW8+xlTsT5FGpkzqbHyeXuxAYO4l3h2/
         HyekCJoqVjGVTC1h7QHpDSRIJvMmO1tkKDQ8lIOjovXJRiFEg/ptZl3QBTG9Vwk+Pnj4
         3seOpoXSs5ecfZ/EZHdpYmno6+sQLD6PNgFUAY+PvjaphBID3Bowg40AUIYYZ8VnslxE
         xz/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672872; x=1797277672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p5sqUKYUPBvhjiRf9zGOFN76J+w7msctIn+pqG1A/os=;
        b=MUQs3VRhf5d1CGSxJm46jSEDcpxaq0Eu6iTEnZIT5cqaQVl30P8+B3b+LMBcw1YRSe
         7895u/fRtKUP6VpmJdmfFs2P1eq6W94zzsB1kdVEjGA+Y4SnMhpq2p20K1scrwssPV0a
         90ZQHEnlaLp1gcp2zOSUIfCpttklEAqjmHYeQy/XERr04EnNuRZy1F7Ivew8ojqOo1L1
         dIsLHc85tICyIENL72CCQ5vLwxFw4MdUpAxDjz20cFf6gtDltSHNNp5IoDZvnEc/4rhb
         S95odLamxNH8jLjsKa/VmQXdYa+NWDsxn80vsYGchvNYcemSn8NahCmmNk1B/Ej2kp31
         vLhw==
X-Gm-Message-State: APuU4Z95TwUGyVF0yuPhTh5zrwFQbXROf8yvPJH4XXgSdlCugzhoYfZ+
	oIhJZtTyz7wjAMTsSkEGTh2lTu/Q3vmSpbtqCUkLQJ5vN9dFM6cEay8WcsbWEbQpG5tEymkxDKc
	IctX4sL+ipVjv6k4VofHjXU91mVIcVSU=
X-Gm-Gg: AZFdTZfXmnJOzSQEDx4StGZFoBSqlf2qCtA8DWyJ/ZzG6v/3IAASwlbYCgIEbr8T/Kt
	y+t3baLxrJenD1pWXhIoUw0OZShA/6X/We8x+syZJpbcTu8gM9kaAF0MjNxYnSW7ZT8RB/boZNj
	8jxUg5v7Oa3srPlhXIPUF2Z+7XH+lXRNCp6hXzqHft1Vr5JyUaS07EzMC2C4yhmHaWkzLnQiIAa
	XweVTRPR8fMvnfkG0qR0g3J66P6zQDsdvU8r9aowjT+3YAgJYTDLcw6bmE9kDgZziUHPy37DuHV
	8sVyHyKHNaUOIVQktQeflfFg7RSlkRTKJJjkCnoQFD+q2uKfX1vRoykuVQ/BRbXRd3Ix91HhKnF
	neYGRLztjhcQGbgr2bBJy0gCrMUMB8YMCr97Ahw7tjbN/C6P44p8JN33kRbvj+L6vZI+iVPEvtt
	T6TC8Y6TFdYWum6p4gpl6jeB64R0xz1fIJYOhK/R5VK49IaY++CdGmYlG++r8JMG/b22ctI10+5
	rx6gSLAquC73VzhtLMHLOJXiGYtwLcf21dCi+zi3RoM/8hiTu7dQi4qzQ==
X-Received: by 2002:a05:6214:29ee:b0:921:e198:ed46 with SMTP id
 6a1803df08f44-921e2471038mr153374446d6.34.1796672871787; Mon, 07 Dec 2026
 11:47:51 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
In-Reply-To: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 7 Dec 2026 20:47:40 +0100
X-Gm-Features: Aa3M54o0EDFdBVK5bnC5-gZa7MxZw4s04xAJcQQLF-_Vwue-sSnLd6H8Jb0AUPY
Message-ID: <CAJVRaEV36sPg866ji3icwVZCzwruOB6GOGzw=+AHKenk-NHy5A@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 11:23, Mateusz Sikora wrote:
> I haven't measured EHCI or OHCI yet. I'll see if I can get an older
> board with both running and check the 64 ms estimate there.

Done, on an Allwinner A20 board. With 32 urbs close took 14 ms (27 ms
max) on EHCI and 32 ms on OHCI, where each urb waits for a 1 ms frame.
v2 unlinks the read urbs before killing or poisoning them, which brings
it back to 3.3 and 1.1 ms, about what the stock driver takes:
https://lore.kernel.org/all/20261207194052.24897-1-ms1qaz@gmail.com/

Mateusz
