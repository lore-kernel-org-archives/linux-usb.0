Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353443;
	b=ZDkJyZp4IlPqnXtI5pGHhJJG8IG5WTEiLsd5LglII1Ksj8nU64+zqURUf8rE2TGVOl3R
	 A5D8v5mk8n/QW7Ksjq3MpVvoT02b+AF2xkTHCa7ZUJOv2dRYE+0KlnwKG1YFFABAoqtBJ
	 K2j6Rt9OOorUCRFfNOcOB5ioM2zyDFBPXwhy2QY/ooTuGCirilCLMFTEqz6WdF/zQKu3W
	 hMccA6cvqo7fnY46w3V71zIAQxl+xo/JC4gf51nc9yWRow14EtGlUqvbsp64U+C798Ax1
	 sglBiCUUvoeijMAtwKKNQcDrq1PVwGphEhDEE6W93P9f+23zTZkDLGfZ6RXrB9+0UcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353443;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RJnNw+XUAfh/l0fpTG7vfUJ0r3JShK+hicrSRoQnIyw=;
	b=K+Xjmp/Dvpa9xWT2h7dUvie55S0q4BPpYmn2eUbeP6IQHfwxUxPUrOa3XScIXu9Ek7sa
	 KPsR9HMnIRBjZ9NG3znUc8MxJx4ygGbP+PDeszK9DHYWNsz5i7+q03CjJIgPs+usxgcuf
	 zWqpnNYsLATbYCuZmcqe0+oHfBGcKJPIoxyBADMKaNYFMTpZU6Ft01XT0SbdYUq6PqUir
	 zBrHtKZ7R1Uaw6YDSoVuF8NEJ87oVh6wGMs1t5dV5/ITcJNOtzJH8YZU8zXBWp8ZBy0c5
	 96U8yFogtiY4iNhWSqXosuYJzY3dGHYXkDgEaI/QfUubrpEGGWqmhd8O5cZ2+g8peMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=duHIXSvv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zZPtpHKW;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A521606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A521606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=duHIXSvv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zZPtpHKW
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 5607C1D000B2
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 11:50:42 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 11:50:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797353441; x=1797439841; bh=RJnNw+XUAf
	h/l0fpTG7vfUJ0r3JShK+hicrSRoQnIyw=; b=duHIXSvv1RI9Ccm3rSIUUB8NmI
	jKM6fhNiY+lmlbx7vKKVUsOPkrifIN0+ScN0HH0XZJmFYHgvmEuxS2D6i0xsWUIp
	xeNFWsODq26yoVnSshkG+ti1gOHFkJERGk4isYvuRNxeb28rHMdVAPEnZxs1mTSp
	Um4HSKpukIqyJ1E/W47dEPizm066VJ/vVn+qi1qk9D0xlRwl8r5zkPxnMvKCMWkZ
	x4tkOv+H2uN3Z1A2a2OnNZog2S5lBPxCYEgNmttEHsumZKoGKI4EUhj3Vpr6zCJc
	H7MnkxjiEgeU6JIzzn2NurfwDMBSPlusuYKtxzbZFUSKnWyrgArLjmYhN02A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797353441; x=1797439841; bh=RJnNw+XUAfh/l0fpTG7vfUJ0r3JShK+hicr
	SRoQnIyw=; b=zZPtpHKWg6O3cp98evEeKruSVOWp1x1JKTtcTnz9DdrMo58JhzN
	KzfFC2grxQnEdK3ON4nJFHMCZKwwFW2d9iet5ppfiNwYr6cGDbI4iWwavZBfeWRq
	HwV/XNHpfSUAwpHLPt3/jcErfTjOHvmGeIRNVFkDdMQQMbFd5ZfhGdu6xTHsBjDQ
	ZMWoscX2JlXI9Ol0N9FJ9fIKjFk2YRuad4RDKjGttcBvl3iFdj60jU6MBu3g1yyC
	7BEZzDNY5G2S2FPYip3q2OoPERZ/aA/s25Cz+mhapMpsTaY2mX188+dNb6WHzdHY
	lL3epyRUBNLZ7px1UsYBbJCTxOSIa2LLNjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797353441; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:asDgDkTtTUIWHxyTutBoqysr06Rm0y33OOhbS6PTH4aVPOE
	USNMN40DbpnkQqiB9hKuY/woVHBLqWPBe3I53CoWguFdUTXrrANy2UjWziH4MEJv
	++ntc34wUj0IEbm5Fp4sTOYOJEb/abSBnjlOeMf+zkMFayJm9znhGbuBHwmKslZr
	8vUUf+EDJDzhWbK5ddXQGduV6bDMoIrSa1JOMohmKx+4dAQOcvTaowenDNCy7Wqd
	/gnUeaZeNrzDWZYAvGxeI9vBCsV1PQiZ1JuIzSUEMCGbTRPXfgY0n7Jc7zw4P6q4
	Efufd3XN1t9FpWEW4jYw9m2fdx587t50ad2IuUQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:McHiR6Wu8ipwR0PSXSft84kAIbACE9vMUvs+hlD/Uv8=:dq/0tJSV8VNa4SYy4pHKQa87o/4dISzqoMaPIgptmw0=;
X-ME-Sender: <xms:4W8ha-ATSZeHaBmr9E-PGBKL6NMKy85EiJyhxaaJDKn0MdW5iTvl7A>
    <xme:4W8ha7GWLNcGO9sxbEEahSIasj9LwdhF0k6U6OGsswOevW83ez3rSbCb0wIZuSewH
    CV9zi0mRMwxWNvwMfsLOvtFNgTd7PIME9rt2FIOnJFG0jxgX7k>
X-ME-Received: <xmr:4W8ha1MEqZ3DWNrH9pVy0Ydh4_vQxeKPAwF2SGcS8thFjS_mK0dKzOvIOO4aUNrJv7H_mdHEZ2edLgotJ2Vue0yr>
X-ME-Proxy-Cause: dmFkZTEHWJRdEVyGULaUU9f9icru5YNzjjLatzyhai3OlE7cdsv5YCf2jFxcQ83aKFJGTT
    XXNxujwV+bUVFSdA3YX8i27rfUKlbUXky5lX1lZrD/NowRnhT4vxXFe9/gGwjpz4cqiaeQ
    hAB79FOhShRnbkWi6aLuMqid82g4D+RJexCzgrMmVobdAG9UgetdLabUKR1TVzkupZyozR
    ejEYTo+MtKd72kRR99zVM7CVQc5FqibhqvBq+WUqDJdRQWcCj0Vn+PBGp1pokv0YCFEhbT
    +87FfXlF2a/lmgZXfMC5L6CmULeF6WFXVRS9qrTBKNlVzgqG1/T51A/DFsWhvtkEI+0bsA
    T5VrhcCufQQ7BCV7CKrWifjIe8BJrWtwvxppZcxLr/aVJ8RXkNxEKa05kWnluvBieOVreI
    cyTLWQ00kdtj05cWimxzQSg9Tr0LdEAuT/m6EED9ihYoAPMCxHdDE3xciVLY8WyQxYlFLe
    D4S3dDN6tkJvvbk5ronLB2qYCgc/FnR8LtqMzSqIaPnmvUiC7/MhiqAx4kv/8GhdI10bO9
    5+vrrJzP2zD6fIls/Bdc6tnTRao8iV1h6w7+ja2vpzIctBC94b7Vu6Tl/a9ny/c3Pag+IR
    aKorYAFU8k3+lkvt99jdg3z1WjalL9NIKSagvccPhdfB58FQTc6Q7JxgiYlQ
X-ME-Proxy: <xmx:4W8ha84e6v7G5UfKTD9Ow-7mh3kpJiFfqhJETTyjLh9zc9a59du3Jw>
    <xmx:4W8ha4hhxGwPdTlmdKEXaz1D28H96h2TDhKDAbtGKggA0DP_Qdggbw>
    <xmx:4W8haxdtP6qbO_kzPRl3eo6ntP2MabCWKYgfP9FACS4jybZXF3CoNw>
    <xmx:4W8hawwZP8XQZ3XGaJQa-i__1yxmNO9rA48XP-TSvXUKrS96Qzu_Bw>
    <xmx:4W8ha2OxKbehBXf0MGQyCTjZZpkNYweAIt1E4SlJYrr_rA0zMH2_gn34>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:50:41 -0500 (EST)
Date: Tue, 15 Dec 2026 17:50:27 +0100
From: Greg KH <greg@kroah.com>
To: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: Move USB2 speed lookup to host layer
Message-ID: <2026121534-aerosol-diffusive-a382@gregkh>
References: <20261215163011.271141-1-mahendrareddy0435@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215163011.271141-1-mahendrareddy0435@gmail.com>

On Tue, Dec 15, 2026 at 10:00:11PM +0530, Mahendra Reddy Cheemalamarri wrote:
> Move the USB2 speed lookup out of the Qualcomm glue drivers and into the DWC3 host layer, avoiding direct access to xHCI HCD internals.

But why?  What needs this?

And didn't checkpatch complain about this line?

How was this found and tested?

thanks,

greg k-h
