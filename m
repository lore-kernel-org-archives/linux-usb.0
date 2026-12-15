Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355600;
	b=eVeY7PonNrzcVnWxvhZ9eIsOh95F8OHfkFAVWcmKsqi+/YsCwyFA3C8ss1afQOFg4f5q
	 3Nx+eaXYUsVkn8JK5uzKLvMIASoNHZ0hf4JDt54Nq4dipccYy5N2TPELv1o87BuMuWBg4
	 3Qcu2S4FTczTrHD1WyNOPXW3cW7qjSg+hLjQqq00h1oBCILPLNxTdX6/9S8tmZyTNB81s
	 X+U88Id9ENEyK3r9LwsYrJmBhEcXQXsZQlFSqZZRA8t3flp1lXfri9wR5VunnE1V4+L2H
	 FS4aSdizHAXhTH6WHbYpgt+broo8bBc0uyAkblyMy7kMx7AHLeQikyU9a56BpQb9rBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355600;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rXOZmUISTr85x2M63Xwr87LG6r7u2JQQc9ohODcfm/c=;
	b=jIw4JuFkexZacTmQ4eBPFT3ROy4a1HtqpKWx3KOfLMYQmnYTwkBik1eR08NtCFQr8iId
	 +EvZ4EcdodhF7GIDnGRe/hTmbWPBFPzyQnt1sobVHgv3fhqIL1yjcKFdOuXoNUD9vUHAZ
	 OfkdtrVLy7fgEj9HexmOAw/8gC/AdPXrTnUWogFjIPMzKsF1mL2bULsCOXzUEuhCVg7YM
	 rUqzJlf8Z4GAHrrJs8JD0hHq+dAseKu/Z6U033OCJbeQf+iYO2Lct70jRFK8QyIHJ7u04
	 Nir8+WBKkZyEBedShVw4ljHOZ9lUduiJNF3qqFs2G7Ab8BBNkLT8g+s8Zmw+VIwdSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ImR2RbJA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2obmW8Ob;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734C9606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ImR2RbJA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2obmW8Ob
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 874827A00CE
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:26:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 12:26:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797355599; x=1797441999; bh=rXOZmUISTr
	85x2M63Xwr87LG6r7u2JQQc9ohODcfm/c=; b=ImR2RbJAcBZWT4k95epc4K+d5G
	M0Lj/96mMsYVhuId0UaN3h6IBcKy2JWmElVmF+BDBJKKkpCANUKUVL2/bTQxqfvX
	3dtaBlV3h1lvBSCNSZNKxD8Cy0N8j7VL8mZqeVTzfCS9kbIIeYWGnVQgPjsPwQzl
	B33GvYDzCzAzCZDcfo8yXLMnTX0+IY20IHBTZqfWZ05ZDTi7PYub1Hn1PL0oAFmI
	+fnq1T7jV7SIoG2iQpWhm0Cql1AxG6V+PZW2Iy81byyDijVocVwPdBhyGTi6xA9s
	xxEick6PKUrieK4KFRQKxxPWPWuuz3D0xZrHYgn+G+SbBr6EyC4LLlvNihfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797355599; x=1797441999; bh=rXOZmUISTr85x2M63Xwr87LG6r7u2JQQc9o
	hODcfm/c=; b=2obmW8Obl/Zp/DyMWMt/9J4jXQD6X+rsWUFxgjqF1bO8U9SzcGR
	/92T+MMIONVmOC3TGLmAUhzyy8iJA+kxU3diej53Helurs5WF1lvp88yrDFeOo6j
	l4Ps1kuDTTo5pUCXgCYsWEDd6lnxL8Vnzq7o2DJgkGLnBQ83Ex7yEKGbTxjwM7Va
	q7myC5aWcguMfQkxWXrDxKNkxwAmfZbBECxxVEAhNvVKbPVleUCw3jJbJwq8hcgI
	s4DWDRKizcuWgVOWfOTISSvpBIWuMN3KkOIXGc/hPRC6FF7rXg/k7+m0xrxeRRQr
	CztltEB/9gwsfBfpzhETBUBbGXP6Wbt1bYA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797355599; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:R7pAypVJOY37hgGETTodqio8ZRNNG+vvVLfjaOv8foZxutw
	MIGpTaN0LDxZ6SARM80YuAB+OUvCH0ITrswutyH2dFjLeDG/CAzvXQI2PehE05eQ
	heEa+fF6fdq0FQ5dgKBA68KJJ1o/lbz/943ggIzr02QvdhlwZh72D3x3GmvxdcS/
	c3XdyYgcrlYKqwBhtx8UKUwWmFUkpPy/0JxWJbvu/mvA6RzlrGWoANNa96cXlczM
	HLn9JOpp0gWbnp7iIQyvnkY91Tn0YEA2QOCyMPsW2KIF5QELTfpOz75kpJJ3Xa4y
	Kp/EBJUGWDrZSyymZE1tq245hfkVYGlJk5DqkLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZV7kGGpT8T7Knz3DgypGm2I2+TSwbaMcP4RoUwkzQxk=:rXOZmUISTr85x2M63Xwr87LG6r7u2JQQc9ohODcfm/c=;
X-ME-Sender: <xms:Tngha6U1X80PEprY_GlG5bgVnGxyFawAfuEQJ69B6UUKj09ZXlDgfA>
    <xme:Tngha5L1i7jymPv61ITNfd6mvcvKWD6qx0R6MWVkVRi3SRov4jvAYYGQCyMljE3We
    tGb9cQRLxsnrr1ioevoLkAIURjaNegKtdHJDPRLgAXbeVA8Wp0>
X-ME-Received: <xmr:TnghayCQ7tc0paLZ2uzOO-3Jfj6FKsDE8bqQcL3QtFXNj1y7BzdAPA-VCCokhFk7qeO19nmMLlnnbKxO-JJna5Aa>
X-ME-Proxy-Cause: dmFkZTFQP3YQ28g2O214HoqjEzZn2LpiOp2UUcAWBM/AIzSFIUrfSSwMoMuI7CbLhNdzp9
    NLAcBvrKBKvzZKeiCvAmSMlB4Z7v66jawMqUTjY3VQPNhESvQjp/ubZVdQhBIPKYbxq2iT
    JLSD5VTtTf0Hc8nHK92+pdD4ZkzUna4/B8OEibw1cIzXshA02Ct+7RLc6gY3sXvhT2G/+1
    8PSp1A8zQPDoJ/R4ApGMofLF1466nOHgsuV7S+CUr1Bn0Kl8pPgHKjlys6nuXNsk0s5wsf
    dQ2NfkcpAPlsyHB6RXtryQ/i21kSEtduqt/xTMEZ58M/ptvLTVuMQ9HoVFSnhVP0bayWpX
    ziFIbetdpycQqRGw9A1eP2149XSYTrDGJbtpOx1WU+LypfuhcEbE4rJbSmPW9QqBSM0o+v
    gwjGdTcNtK36RRdFVwkjpF2GBjPePfyYLdQBvxcOTmT3rzwQfkVi0BoO0orAherdU7xDaP
    dwoUzCZeMjt3gpqmRTRyu7U0Ic+i4vfZtLZ4PdDBVr7LYrDVkD1lHnwhLCCIyXUohqJZTj
    zJ9b6a6ao/S4gUKvgfF/HEG4XlkuW39rEeSyvCxpYOk9HZ5vqV7lBc19lXTzLMs9EK1lWx
    x7Eha4s9I7qdPLeb/P1Cff0/wPaoPGrcGdjJkG9vfaG8qP5LwNbKh59q4BrA
X-ME-Proxy: <xmx:TnghaxfTHPH2NFfpVmFBEZ3g6YWLIaDaSjh0X7bm97FZw58SAP3P0w>
    <xmx:Tngha526oJu-NasS7K5mUnWyQdFF0ZymgbpzBwYaTdxgFbC8_SL_iA>
    <xmx:Tnghawg5duveWuFw1yOTFOiWbCNBodbyaXe_sLbueIoo-qMk1PwApg>
    <xmx:Tngha6l0-sRsvfVxv5tlLVTwK-8FareGXoGSk1rr7UoI4VG8kTjZLg>
    <xmx:T3ghaxD0wr4fiySgzZ0CXmSPnPdtmwekfz97_damv5fsRKz2vXEmZQts>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 12:26:38 -0500 (EST)
Date: Tue, 15 Dec 2026 18:13:23 +0100
From: Greg KH <greg@kroah.com>
To: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: clarify event buffer handling
Message-ID: <2026121559-situated-engorge-d8a9@gregkh>
References: <20261215170053.276787-1-mahendrareddy0435@gmail.com>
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
In-Reply-To: <20261215170053.276787-1-mahendrareddy0435@gmail.com>

On Tue, Dec 15, 2026 at 10:30:53PM +0530, Mahendra Reddy Cheemalamarri wrote:
> Document that 4-byte event processing and ring-wrap behaviour.
> The current gadget driver does not use Event Data TRBs.

Are you just throwing a LLM at the FIXME entries?

Please do not do that.

greg k-h
