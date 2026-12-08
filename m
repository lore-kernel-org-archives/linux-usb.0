Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762307;
	b=ZTKGOfuZcOoeeF2B174p37J6YvtcxHo12sFfpefp/Mth32nJQKagGKBcBVVJfBBk5P+4
	 ip87PaIReSUKGoYO+HJuVvN3NEk7LFQmsTBrLkNYVmOH1JlVqDdrLZaI78fYC/1Be6zoe
	 pfiq9idXDtDN18s6vH8ygGscwjKHLlMHm7iQpdbLQ5egyrfLWVD1lLslw9nZZcobStbR3
	 f2SeZ/5LMAt1QEarLILp2ZK1XjVrXuKnIs1fFMuBuD9sXV8DvV8U9QIxkuFxhAlhaYZ/P
	 q29cs+vudeYZRQzeZ7NOVl/YcbF4itzFuZy/6f9lIUNuyXkj5d/CbHqTkmYrkBRsKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0DK7W4CGyegmnkjicEGz/i+OpkcZ/fRHpmzjV7Kwld8=;
	b=2jzSdIMh8UG1XHO4TFCnda0wLiCGU/X9/3QyMTWqdpocdI8dFxeSDfvyoNEnse9Ag3P7
	 +4bcwinmGCNh8NHwhOyhPtATg48zF8m1424m3rbVtPX2PP8Fc9j8Zg15U/5B2ERxa8Orx
	 CohpgOKsdH7vGqNfp+kfR/hSPNx1vXPvrPJPBm+jQl1nnhI/DGzWnVkkcTS9WjJC+tL+x
	 RlNlv6IiF/O1y8CgHeiG3B+E7NYembkGH+Y9aCfk6sJfHKR40IedAq5AT7r/ydtEaQ3up
	 DIfiX4aUB4n2XtujAgH9p2igfYF/uhx5GV1Q5VSSMhrC1uTwsWK70e/zFafV9BSnN8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=GKXxxelN;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC6F606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 20:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=GKXxxelN
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c03f0e077so50079eaf.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 12:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796762305; x=1797367105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0DK7W4CGyegmnkjicEGz/i+OpkcZ/fRHpmzjV7Kwld8=;
        b=GKXxxelN9Dx/d+C9E83VEBJG4lJ1Pt+AtiG/PdYNePWGJyM0LzklpSCVx0zjrUyNAB
         soP/2NHQU2s5dVqDmvDbD53dDXwAIZF5YromrNAuCzT19Zs5TZMOC4S3AO9Q9SKDwnR0
         mkBa9WR12XpE369iRk9ZM/h2YuMx2dl8rR6ew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762305; x=1797367105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DK7W4CGyegmnkjicEGz/i+OpkcZ/fRHpmzjV7Kwld8=;
        b=OpkcwAQ2paCTF+A0aPSlAuLeAIEGcUupDxQRP8FNlR0c09liQ/ssHwygnXs1C6MjSC
         KtrLBecaP71g5xunOxH9xQhThl+EAKH8tje7yUM1nVgiSNcWfK3OkpGu1AsUsNkixuGa
         ZSZRHhNs7ZdbqAN2ZLJJ3Eos6yoEsWJSI2+pdoaI+WzFc8CZRNgd3TqPNIkL/zkriwJi
         ckQDWLUZYK4t97L/DIwSwtQ6cCuzwjU8dPJDX8Gas9EjE8stwaFW/1N72tgICxkSiygs
         /O28Ai0UkmU/g2pmGzFRupYSU68tLD17+CEb/c65uAXdtsx3eAsGpC3vHdwNGNZNMzu5
         +JrA==
X-Forwarded-Encrypted: i=1; AL+hErFPGxKZ6WpuGeKP8UrYL873Mih+JUqG4sQTtNnKUOiYbMOr/wOq3TWaVO+MNHTNTBJRk+M26wn2sCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WsUAulAegMIieqI3OjclMzhmotdL0WPorU0rmXO4D+cl7ZQQ+
	tsbNryp6a3kEHKtXx01XBOPG9QOdUgXglchuvVKQYw95UTaneQ/9wV5FZyyVcNUC+fk=
X-Gm-Gg: AZFdTZfdQpEfo60yBgpnPFlVJIJXHNzStEn/SzQluMyfn+q2tNUolS7YHCOdzuG5YP6
	v+6wtqH3mF1i65YUc1GuguPFJRkHr4S16J897QsgwycDp+AU56gkr2XI0coBWjC+tt/9ObayE4D
	VNJAAi/+XKnLwKQKGD4ATF4DFoi5hoRXHFQ0MRsnBMUbXMz6GbKeJTkEJtIOqXeTegxrJfxVjAu
	aB6w+I4US5Ps73PJOySnp/t0otlU20P7xZld2q4N/0j6//k9r4yGMLTdsaO9zKXMeqARGZWgub4
	0Y5Q9NXRZGWVePUZE87PEX4+iyZC1KPf9nB4twFLnXMRler42YYMgSwn67hfWLVNbxpF9AEEAGc
	nHkkx+3qy3YQWAfJ6cDsDd/UgBvbQ4cEXIzo4DBXozFJvtjkxeu8Rda+2L36xB/AD8tqncJE3EF
	nNazLCxOOgbJ6tREIjG6V15WdqXiqNUdWQb1Lln9Jmg8VbRDac3MYaNE3VMbkJdShFDxxPkfwNK
	m2/EGJ79ZER6zQdmAREfBWA7LwCBXv5v4ljy81xQyE2dqPRBWz7v6Gv5EKSKAT0YFuBFTceielA
	qtWqNFJw371fdsPpwVUOBWURzVT5QTOML4+4
X-Received: by 2002:a05:6820:161e:b0:71b:3f6d:610e with SMTP id 006d021491bc7-71c299e2b93mr631452eaf.33.1796762304963;
        Tue, 08 Dec 2026 12:38:24 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm482800fac.12.2026.12.08.12.38.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 12:38:23 -0800 (PST)
Message-ID: <3e6637ff-2fe5-426e-9278-88b30054e9e4@linuxfoundation.org>
Date: Tue, 8 Dec 2026 13:38:15 -0700
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
To: Piyus Kedia <piyus@iiitd.ac.in>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>, linux-kernel@vger.kernel.org,
 Kapil Vaswani <kapil@presceralabs.ai>, Shuah Khan <skhan@linuxfoundation.org>
References: <20261208171242.443879-1-piyus@iiitd.ac.in>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261208171242.443879-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 10:12, Piyus Kedia wrote:
> usbip_pack_ret_submit() copies actual_length from the server's
> RET_SUBMIT into the URB.  usbip_recv_xbuff() rejects a value larger
> than transfer_buffer_length, but a negative one takes the "no need to
> recv xbuff" return, so vhci_recv_ret_submit() gives the URB back with
> status 0 and that length.  With a server that answers cdc-wdm's
> GET_ENCAPSULATED_RESPONSE with actual_length -16:
> 
>    BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
>    Read of size 18446744073709551600 at addr ffff88802709e800
>     wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
>     __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
>     usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
>     vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
>     vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)
> 
> usbfs uses the length as well.  With usbfs_snoop set, snoop_urb_data()
> dumps past the buffer.  usbfs splits a 16448-byte bulk URB on vhci_hcd
> into a 16384- and a 64-byte buffer, and USBDEVFS_REAPURB then copies
> 16384 bytes from the 64-byte one to user space.
> 
> Reject a negative actual_length like a too large one: the URB then
> completes with -EPROTO and no data, and the connection is shut down.

Sure, but is this the right place to check the condition? Investigate
further to find the right place for this check.

Also, please describe the problem in your own words to tell me that
you understood the problem and the fix you are proposing.

thanks,
-- Shuah
