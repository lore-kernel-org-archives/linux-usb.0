Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236811;
	b=NmNFmGQ2SSZ5n/QGZVGm1TIudxuZM/+umcAApQikwQHlNbRZDQQft6iKLbJx+RFQT6JK
	 Z5rflsbqWsQpK2XRVn5LnlAxDzSFor7NsZmuHN4FQmVGatKxzHRYBXC+H5KIpxbPN+27I
	 AxSGT8GuX5Z3qXDc/QwRElFPuDpGBmkbC4S2WRHxIcacHMuJUeLcp4big7UDWcfdl9Qzm
	 xH4x54GKBry/uaKkR2XFyzixNNspGOo6zSmzLzNeL6Pki4VjnVRgIf/fZSR4BDevD0bnp
	 8cP2wXJzRUOmgmUXad0G/srIOU7Ax6TcH8QUSolkBuspf4nIj67KxHRdcFwaQixCc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=u9P46KzvZn5O5A0qyUfloruC++b1V/8NnnTJ8vB2z1U=;
	b=rQZPpUfmKNASDI+LyqbHOWilkJTEeBWLv/sG8G4SC08ksr1WZ5R2W7P8uVfiEmF9Ror6
	 Mg/ylfdOdiPp9FX45qkNIUiYVqzgrhASBdtWCK1x7anLpJfTCb/8f+tRezjBOgc2KRRZr
	 VuWhzvsf1mbxB5luHXqie097jmyTDsrZyrZe1fEsV/ARDHrWcz8/0WR1AS1ChGEKsUuwE
	 vHzT7EKAZ1wcq0ZmXKeFCt+EMxF+lthuX6w1b8f1qjV8OjK4VjXem4xoK2YVwFfKcPGD1
	 PoJRx9zs2na3BVs0foNYFCXSHW2Hz4/FJy8NiABujaBNsjjInwy3LVnkGvE53gS9Kfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=hlxVXybc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H3yYvyzb;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BC2606A682
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BC2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=hlxVXybc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H3yYvyzb
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 7C2371380162
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 03:26:50 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 03:26:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797236805;
	 x=1797240405; bh=u9P46KzvZn5O5A0qyUfloruC++b1V/8NnnTJ8vB2z1U=; b=
	hlxVXybcSuQXbivAS2or4k9mOVdX3kSjgh+dl3JGY8opDpL00D1Y6OM2ygrmQ9su
	hXhm7Ry+q5P1vVlrpKUS+4bZRL3Wy4BmpA3Gd2DDipVFSvC7dqEBJVjPoAj9J2zf
	mv4QFq8x3zCPi2yuKsTualBcX3EOVysXzBtAWhIHW29TzdYCs085PNHz2dKX7Vki
	gMv+AgnLl1I/QwDlwH7PziyUxeV0ty6XRVvaN2gDs3RMxtykJ5LnzR/b5oLSE3Ag
	VclguKwNVzkpq8wtjmg3EtD3vioDKdoZoINBkarbRCX/XlyWFKLBmiOgdIEw/xuE
	FUDgBT2BFRx17KeECYnLlw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797236805; x=
	1797240405; bh=u9P46KzvZn5O5A0qyUfloruC++b1V/8NnnTJ8vB2z1U=; b=H
	3yYvyzb1pf456ntbjebvl1KbwUEvlysW4XF2Y6DsYLQQc9lh3Wmdk3FNptYw2fZ+
	prMIXCiVGfNStzKsL5HqjjCH1nFzTwRXyiokjF4ZqGXMNZfAKEPinL6wvXe6iMAT
	vVl8Tp31u2l6aEyw6SSEJBV5LF3iRmFs6cKxaXQ0umnETldXjPDwpgxa1fTWUlIy
	tTxxMPlEJx/shj+CFTj/uLISP/M9kyTVsewnpKOHWjK8gXu2dXRMCsameqFRsfc4
	H94lVaek1S++pPo0gksLMM3qnRGM9lFyzBlDugbIAZaM5QuH+Y4nVdNG+4yuf+GF
	AcOkUFzIjZFbCHY/DpCUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797236805; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LcFPzh/bkOQFLny5+OdZj1uXwyfTkKCVz5cs3wBiiBUgyVr
	Kp4hKOcHWY742skrpYSp5mAPHy4t7rnG4HHd3LWYiGPhpTRrMIwu2fm9QUB14HKX
	vxR2l9DoBDkZww3xiYMUL2IciLbzmH26Zc2XWUdxixZLq4XN90EFRqEZLkFX0dFn
	eDyfl52ZOm9Dt+4Raay2GerZH6Lo+HUuQf4dchgutJ6rha1fKd/XGlGpbyKfSIhA
	utUGfYytSQLWPzRgwOYRU7rvSjHWq2u4g+RsWD/Ydne493nXbtZMHt8z1qECHd9W
	xPAz2qs6kLggnTUTAl4LbF7nartlpn1L28s5rVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Cvrjr6sBEbDg8eMotYLjPskmUpx2tE4rOletDrLKHCk=:u63OcsD65Usipof54jnTLr3v+ZUL6i/DojgpyWnQKt0=;
X-ME-Sender: <xms:QKgfawLk8dFGg1Tr0Y1sz32XwY-TuunRe7cc8kORK1fZmPEe31IcEQ>
    <xme:QKgfa6-0PoCdy2e3Pp6SbZlodxENXdf4EKuq_vT6mtkDgU7xyCFfctttpVBcispbL
    6yKsF2OjMceT0ec0ip4v1AfnXQqm9fbrHjE2a0umcNfH_ajTdjL25M>
X-ME-Proxy-Cause: dmFkZTGVyVZuEv2ffJlPnRZDb4VBz16YWr/wHqPRJCGztR3+wwjx6KqfgWzlQfQKyoFRa3
    E6zcD+4A7BE71IhqIqcXTWZiZIs/+0gaqhWX3Sm460jFqQ1NDUaNd9JJOfIJ6FfzBSWh2A
    SlK65qlh/smiamT4cTyY+NMLG1Rfy3/BYK6NNRu1MU07wa0+eEo+5LPg+jPTz+m6enGbvC
    Au7D2JrQAWV/jJBSHyBC9LQa6lVT6WvEk+9W/DtzG0tP8dFCV7pN7/6K8epdFby86VmtmT
    BLnjlpkPGvfRzCUWPaUsQDpSTLOYTosoRl7bsPBVFX78yUkRr1nCjxbxpQs/wefdPGnBBY
    zY5d7xZXiLuBWFQBe24c4W8MODaPLzA7tzTnMQqj0hLCXcWUHI2mZe0mqhgDYZHKBdbNF6
    qmXSGTBf/xsmeh/FngM6IqI8ISCrpSVi4RfYvXPxrtBb6U7Sn4xd48oXJ6Bh+QhNfnNnTk
    +8ki9f2rjyYF7VtxPX4CEJL78wH5Oj1Uq6ccY+2igAvKn6Vd5OEOSoszp9CVVzUHj7lnBt
    lbq15POGMXS6iYaX2PuJKUHRVs2USTKfWkZ76xHqx0GI3eY1GD4v/lFP52TnMZ5bqq50AX
    N8c4sJsK8NPOoiMcih12eB0+L+EZ9u4qN7adbL1fArv3P5ikLeKSKpvvgg/w
X-ME-Proxy: <xmx:Qqgfa2tjVACvSKmZjX1GQFJF7ualTtFlC0emXRoPz6vQEOQEOxxiIg>
    <xmx:Qqgfa9CzkpgrNk_PgaJ001Y10dqz-e1l-gbgynM0aV-HFY-Lvj38bw>
    <xmx:QqgfaxAGTi6TX-ssB-kzZwJ1uPxyTCqfj9Fjul22cfAUYuCGiWDwmA>
    <xmx:Qqgfa3rGaXJjio-j5vLi3vlMv1bKdQGDJUpDxNwgJg4huDKPcTPBCw>
    <xmx:RKgfa0xEp6azIzSUDK_WNLX4iXM1K0xo7zoa9m2BSzeuFiVwYm-iqMK0>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6409FF8009C; Mon, 14 Dec 2026 03:26:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A-EUj5bwVk_-
Date: Mon, 14 Dec 2026 09:25:20 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut@mailbox.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>
Cc: "Rob Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-usb@vger.kernel.org
Message-Id: <adfb3cee-aaa0-4ba7-9c74-09e5e9b17bab@app.fastmail.com>
In-Reply-To: <05e028fa-bdf9-4dcd-826f-65dde16420c4@mailbox.org>
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
 <6bea35a4-280d-4bd9-942c-ef87fb578590@app.fastmail.com>
 <05e028fa-bdf9-4dcd-826f-65dde16420c4@mailbox.org>
Subject: Re: [PATCH v9 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car Gen5 DWC3
 xHCI USB controller
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Marek,

On Sun, Dec 13, 2026, at 15:22, Marek Vasut wrote:
> On 12/13/26 12:14 PM, Geert Uytterhoeven wrote:
>>> +  clocks:
>>> +    maxItems: 1
>> 
>> According to the documentation, there are four clock inputs: two bus
>> clocks (which are always-on, so can be ignored?), the programmable
>> USB suspend clock, and the external reference clock input.
>> 
>> Missing clock-names: "usbssp" and "usbrefclk"?
>
> Documentation/devicetree/bindings/usb/snps,dwc3.yaml suggests 
> [bus_early, ref, suspend] , but SCMI does not provide any of those 

DWC3 on R-Car X5H has separate AXI and APB bus clocks.
OK, so "ref" and "suspend" for the other two.

> clocks, it provides the abstract SCMI clock 336..339, one for each 
> controller instance.

SCMI is not hardware description, and those abstract clocks don't even
map to the real bus and suspend clocks inside the firmware, so Linux
will happily disable the suspend clock as it seems unused...

> With the remap driver now in place, I think I can send a follow up 
> update to this binding document which models four clocks ?

Yes please!

>>> +  power-domains:
>>> +    maxItems: 1
>> 
>> There are actually 4 power domains (one for each interface?).
>> 
>> Missing power-domain-names.
>
> Does this make sense even for bindings which model one power domain ?

No.

Oh, IC... there are four instances, not one instance with four interfaces?

>>> +  resets:
>>> +    maxItems: 1
>> 
>> There are actually 4 resets (one for each interface?).
>> 
>> Missing reset-names.
>
> Does this make sense even for bindings which model one reset ?

No.

Oh,IC...  there are four instances, not one instance with four interfaces?

>>> +examples:
>>> +  - |
>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>> +
>>> +    usb@c8800000 {
>>> +        compatible = "renesas,r8a78000-dwc3", "renesas,rcar-gen5-dwc3";
>>> +        reg = <0xc8800000 0x100000>, <0xc9c54000 0x2000>;
>>> +        reg-names = "dwc3", "glue";
>>> +        clocks = <&scmi_clk 336>;
>>> +        interrupts = <GIC_SPI 795 IRQ_TYPE_LEVEL_HIGH>;
>>> +        phys = <&usb30_phy>, <&mp_phy 2>;
>>> +        phy-names = "usb2-phy", "usb3-phy";
>>> +        power-domains = <&scmi_devpd 16>;
>>> +        resets = <&scmi_reset 336>;
>> 
>> The SCMI clocks, power-domains, and resets do not match the hardware.
>> FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_USB
>> clock :-(
>
> Maybe the USBSSPCLK_HSCN_USB can be handled in the remap driver ?

Yes it can, just like on MP-PHY (see "[PATCH 10/19] clk: renesas:
r8a78000: Add MP-PHY clocks" sent by PM).

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
