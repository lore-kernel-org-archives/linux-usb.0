Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667103;
	b=Z8Mu3K5opbk6LBdWSe0GCY4ZqQMKJScG2ypjc89t2wSAb62sbmC/SWHI0aRUleuy0zZB
	 g4bET7dwYFarcrWEoUfnkluqFBfqIS3ZFPb2ACGopB0SZkJ7OgkUQFrpL1JeR/5cYG1MD
	 9CTUxShaC95G2d0VoP/FI3/27BLOvhYn5hn4bbiGzyDxCFAK9dQudJeT2lEPz+r/GSFvw
	 kvSlThbKY45m171stOuyh5tar29IsF3L8EM1qmrQpIuihCjHnpuMCTlvsVv6uuz0DnKkH
	 JOPmGqufslrq0vwZrGOITJ0SyPIVS2ZJEi1vPxp/ARbun7EMT4tpDKcL7J2GiBWsoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
	b=y+BsH4Sg8JhxIKGvhxE1DBMvyEqSnqjQ9oTSMGgOOwG9dnweJVh1GmQtVOMfhqtCYKHM
	 b8Px2fcUSixO3mO511gm+AWldpKVH9KZlNJnFYl7ca7uDhaYlXoWV2FY5GiY6X8crrHGr
	 +2YBLaoU+FTpk1iL68lqe7d1plBQVG6JKr9BLGYwz0cEepo0psIQ9IjvEFGuE8cFSAxZm
	 aL5SDVtLnGwMo6GfPoeu3IKY508UUmqD0V/Xq2jea5yKA85eeljcIudgilT+gdGnN6ZvG
	 nDFLHHpkTXEe1ORNfyxpIVxF3hnfKoUoFT8Jc4YQc/mWrUm9LhilodDFsQjSuAJ73PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRQzWJCw;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8F6606A333
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRQzWJCw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2154932f8f.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667102; x=1798271902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=ZRQzWJCwcRa5Bj0wjIL0FrZAFNmJQU8PJOqv8UE4iawEu8IIY5hzD2V/3pmxapnsg2
         wl87TLDvR6oWg6uWQl6zq2+DsRuBihEsG3N1H5FuY2N9xHg1fFnZrmgI5dn1MRPyTOkp
         J7kJ86ujfAmz4ru6T/d6V7TZxYE7sfSrPe5ERn0AJRcw/6s4D65sAHmAkCZXdvMVJfQQ
         eBCFEKSWRrOaWkGwrvrVa/ZRFGhOy/SOD8hgsYTacZAiFJQZiwDyr7oZjhEOQkZmuOZW
         TL9rDdZFJ5FStfyYa2vNhJm8R6S3WfvWQTZ36Bfk1Kvifdy2vhVfc3uYHEDmhCN6z+z5
         bL3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667102; x=1798271902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=HcrGGZetnn/8/dAKW4t5/0PsjZJKUivxvgic4U3d0HVX1ARIkaHL3hP2kupe5SAw5F
         T7bao3nD7S1aD7Df+rgYjHKCr4BRbEJniCUum7rFZfB7NpLT/o+WblvrBsHYAXLft++H
         bvOt7ihLBFR79xaa9DEyFxRkrfN67kiIOQ9YJuJ6Y6M7BPFSI9YBxhwmZLIJ2Cvecu9F
         ubkgiWvORGkPcvAgq5B0zstgMk1mUySlrPq+a/RjZp0HNl28gA636myq88lftoVyxh/e
         al9JD9FdH21vjLYKEhXy6J3TXzalgKxBuBEIGGv4gdeZ9UkMTXyEJOcA9Z27+pOn6NAr
         aOCw==
X-Forwarded-Encrypted: i=1; AL+hErGwig1xfJWfvzFwdKfPwLXwPedwZhjXSccviccM7Q2XMcHA7LAN4ud83Pmtc5JmWynNSOlBVeHfqxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEymnnWWGDFW89g6+lf5TBk/0hxPC6+8V8GWLGHpFMOtoHqmxpF
	2I0C/AJLsTMyx1OeTe344+2lRXxrLJVw9aWPxYbrIetesEbEr0fvm54a
X-Gm-Gg: AZFdTZfm7dL+9e7uT5PHQxpfzpJ8uC53L9CWQY2Tt/sXq2/0De0avtOmhQK78mawREn
	RVGRNMdXh88Lx6c/qEyfPMs1YlzVWJ/Syo2KuPrtVPE02vMQFnooGchC5FZNsM+0St+4bxn3nb9
	ECxoKNH5E75EXSjMezo2QgfQo5h/K+6pBol7OZ8hDlYA8NyL/vTSdgvNXXRzIW1LPJUDUUeIf04
	IcwH3cL/67qCHf6dwXdwcZW8z4MfajzxTWQgpse7zdTgyonAJo8lJnaY8v97xImlemiqNEQao7T
	Xw90phfb4/T/aXUFbTYyBu+Zjkxb3Wz1Te7Di3dFcMeIN+2Px63JF510EQ1nRBEtXcefTfSbivg
	+9lHv64nhfcGDZdG49behhAzKFefxbkm7THs8JoMCcwfndE4VEOgfaUuIHwBcdMhT0E1YSXraKf
	ApQcOF699mzJ+fboGmrox7Zj2SduoC52mMhGK+gaJKE6B87XPHUd54vl1sm+oeFcXjQZ4hBcvcs
	JmF6ms3DmXp5pS/+zJ6Lnc4fCWu4AS6OneGGN+eKP5Z7b4z70K9VwKdthMWrdrYwZDBV/TcObcg
	Czrb4rwTH6RITeWLntyFszkFm4N6xNLjxjC6E0aL2mcd0M2/L9O8tCYVAlW4Xw==
X-Received: by 2002:a05:6000:26c1:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4eef34a0905mr1191112f8f.3.1797667101512;
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Received: from foxbook (bez169.neoplus.adsl.tpnet.pl. [83.28.37.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm212258f8f.21.2026.12.18.23.58.19
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Date: Sat, 19 Dec 2026 08:58:27 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, philipp.plocke@delta4.net, acaringi@redhat.com,
 bhelgaas@google.com, gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, rishabh.jain1198@gmail.com,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219085827.17a9423f.michal.pecio@gmail.com>
In-Reply-To: <20261218195629.18104-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
	<20261218193937.0d289b7b.michal.pecio@gmail.com>
	<20261218195629.18104-1-jearil@gmail.com>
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

On Fri, 18 Dec 2026 11:56:29 -0800, Colin Miller wrote:
> On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> > [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> > [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000  
> [...]
> > I have utterly no idea why 800 chipsets don't display this symptom,
> > until OS-owned is set and then they do.  
> 
> My 800 chipset controllers read exactly the same values as your
> ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
> and it looks like the bit does not have to stay set. Having it set
> across one S3 cycle is enough, and clearing it on resume does not
> undo the damage. Details below.

Hmm, OK, thanks for all the testing.

And by the way, are your webcams usable on ASM4242, does ASM4242
break if OS-owned is set?

And do you have the original problem which caused "always assert
xHCI OS ownership" to be written, namely failure to resume cleanly
and "xHC error in resume, USBSTS 0x411, Reinit" message when this
commit is reverted (or on old kernels that didn't have it)?

It would be genuinely unhappy if there are motherboards where no
OS-owned breaks resume and OS-owned breaks UVC. If it's the same UVC
bug that affects older ASMedia and Promontory chips, we could work
around it with something like:

https://lore.kernel.org/linux-usb/179750761244.7.16958346693573846025.1869202912@yasunobu.dev/

But I don't feel good about it, because OS-owned clearly has a side
effect of "breaking", "downgrading" or "reconfiguring" those chipsets
in some manner and full extent of damage isn't known.


Mario, any chance somebody at AMD could look what's going on here?

And if there is any simple tweak we could apply to older Promontory
chips like B350 (which has always had similar UVC symptoms unless
patched as above) that would be nice too.

Regards,
Michal
