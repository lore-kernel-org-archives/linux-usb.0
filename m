Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323171;
	b=l/8LMvbHYPaQLJe+DyO0glBU0Sdpk4DQt8ZiUYcZqh6QZmKFA2acQO5LR4i5tOFYDACw
	 85C2LmePrpR46bFZUnNzLlGIAwNC60tCDoLk1Fy9+AfA8/UDl/aKeSsd8rN4f8p3osepH
	 DIQ/seEHNApBt3FkciAReK8cQlWuS8Le/z095iUxaVkHEwLOe6RW4gFpNpg34QCMJaGqL
	 f6jzmIhYHZi2/vCdK9gtMbZzzVYoTGKnXTs4Ab8GLxMKHI4PwzuDzTNFsBul75Ah52iyK
	 2x92pqOqkzPlCL7bgUgDhIrlN8cv8mUUiNc3zYD3I7IcFWFyS0vVjUZ9z9JS7hP2mWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323171;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9e4IUoGkbmPH+HPX3kN/aGzEC7TYL1IlWm0TYt2VwTE=;
	b=edP5gmOyXKlY7hhvbNrrqum2pVppZDWcM6Yr0tyl7rbvnuVjS/bN5LbHKcbz7NNEUgy+
	 xTD3MYDiD4ySHlqoM6GrCLf0Z3FSDHKbEMauFmXFVcxXEzTy5xGGO8jfrdxFIIfMEoA8m
	 YMwbLqmg8xDgXOujf96+HoSdhpxDgy0xJL1oWcV3q43HK4qPbAAipBz6E5y0QEMFRTIHn
	 CBkhHXM9pjWDQObV6Cu1Yu5DjO2pfaV/4VHSNeCsgeOGqXVb+Fheww6vOWXLKKbm+7n6a
	 ewFYuVi4EYEpW5lU1UfDckNzmycf5iuIEpp/AzaYXAIoRaHESM96NOy3R3efxnNrF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dBIjJ6So;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r2HC3szd;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF04606A32D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 08:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dBIjJ6So;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r2HC3szd
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 0D19D1380339
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 03:26:09 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 03:26:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797323164;
	 x=1797326764; bh=9e4IUoGkbmPH+HPX3kN/aGzEC7TYL1IlWm0TYt2VwTE=; b=
	dBIjJ6SocmS/e3iR0iK8W/3xSKmaLpN1kcijl4xYG6K8ry5tZIO4Uj6N7ecUNLIU
	eFGwV37u8sIkMxQgKeLdf38057U6mxhNWIHFPJQ/kr+PtDzkT1pWwHcP6p4kib1r
	+jjXdDHYIohFs8ItGWHG0CATLrhCtCJoeRqh37FwtMyKjf13iOGDoGvzwwAKH10L
	KNSOy8SWUQBEUUve++KmZ8gCxRFoQkEFgbop3DGC/tdl+0CmLbzkM7FxcQ0alLzp
	Br3dRtDb+7Q+k8z6vRSBPSIA6xH49UC5M6puCRRC3QoUb8CfBwMg5+uLkP5r3Yrr
	Ls4J2EnnR9Al9Mt5gRxsFw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797323164; x=
	1797326764; bh=9e4IUoGkbmPH+HPX3kN/aGzEC7TYL1IlWm0TYt2VwTE=; b=r
	2HC3szddHuT8748RZjb40hmBOont57M/MRiSO8Gt/KH5XPgeFmQssMrbB0K8J0Ow
	G8ocprAnpdpKu4RAPPPwMm1ZEVIwPw232sV7wI6qzhDBgbD5XDWfJLfGxoXhb5h6
	joM7vzR/bbQE633ow8boRF8vNZedpk7BKe01dNaKhXQDNUuO76Y+etmP5B6iqkhB
	rF8l6LxGKiOu24zCtdr44NTBKtPw+vlCtBC0galq3CGrfv/ZUu76vi1Tce68HNgA
	SVFbyzxXIghkkE2qw023maTshr2GoFGhFeHfN2M4F2JSJBhy9QwpeCboZV7rJZ6a
	F1mo/6QpEf20VW+/sD7FA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797323164; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:G7/Tf49jcJfgmDlYRMfoDDWIg6lQ5BmuFkOoqZmeD8TE3pa
	ENdHug6Hmc+JwG/nbmO2RZL8GlTlkOkHZz8O3oirgH4NshmTtMJSjAffK+6Pyhh7
	qvSQwspZ6MheQylmCL5MfP7Bkeet7GAoVNpw0ChMs8JLOFVybI3WNLOMwZeN+Qwg
	tooQuTv+LiBgFDiqRSATW7FDwOo9El8bKFF2Y/TwSs7ilKS7mUzCi4v6+R5NiUI0
	bmSzcGXemXZ1PJMIcpGcTuiaQL6NUQtjxTuSDCUXvKWdOVORoKnuiv/U2QkOq0FR
	pbChiM36+SmWD5EO42zxon6wN/tm18hz1gqmbKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8OXdnk/ti+wfthb5QSqO4Q5yfEi8l+UmmzhyACUYpn4=:Yylxo8ddyRc6rQDwhah67nGwD4Lrmc3fqI7lOZSYcP0=;
X-ME-Sender: <xms:mfkga3oAqKf3dYMVDqh4d058hC2LnGvPfou9bp9SzBpL7nBZfBep9A>
    <xme:mfkga8ej_Gp05ImgCHFKf0wA44npnFajnaZKkPW41tOe7msQGmbAYgtzxFfWzI6bH
    idVfK61fsAqZMYsvl86g4gutoU0ST9GrMj1CnzAj_XE3r_S_izpdILd>
X-ME-Proxy-Cause: dmFkZTEIQXA39ji57y8YexzuVitqjyIVnR4qTNvGTMUQyxFlKcniWTLwdy0EvEJn/ZIArN
    fARHgJXKOHln04yxHml6t+sgmzGEfS+bKVDoaRpmK9w4HdIHcKJncXbA2m2qg0jTKPDUsT
    OsUsu8WG1hwarW2Sc/vILkmUdOT+ny3Ut1KCq21KLkCOh5MuIAl2NF4hg+vsokYgzmo0TT
    VvJ9hFbT708YzktVVFCI06gsEkGGUFFURatsOJ916aibmZQBxjAWkU1AWi6oTFdybCZvsR
    mRzBZ71miaaRAwr/x/+V71mhpEkMLEKAnSUC3apxmQl/0QH96fNnNXhi8euqhI5rUiV8bx
    hzTpXaYa0eTezrk+bW91aNYeUTrqFtRS90Rx1dRkEp2YZVvVl97GoxQ9XNLvAzoVB0+qUm
    J9coG3exKsnJFTxRMgpBTb4TIU2CjNGSLfNyVrkFY3jQskAIlHDGIyIG7UqPWxi0XDJ/WF
    FJZGEQUw4s3iNg1kYFneidlRRfguUzIXlbsQcs4jbPdK4Z914OWXAA9ro3h+vlqq0EDMQ+
    uCOnrjmuDfuByfJz2bIAzjdgocYbzs1AhmouYCn044WtcTr/eaCKOXJIX7r9d2NabJTBii
    e54o0tYmOj8u7+fU1vVZPfyStgmLI9alb//H6ndmIs5xTNnz2M4z1DMtvH7w
X-ME-Proxy: <xmx:mvkga2MOSY_PctWDtl2viPQh1I83_4F2rYFVIxSCxQX1JiXxbADMaQ>
    <xmx:mvkga2hP-vSrO3FWNmMLt5hl0SSRFpUAz6pi7fcG7T1l684hwP5iBQ>
    <xmx:mvkga8jVVdz83Au4DlsmIH4Dp6hzS2vi4UbRBleHTWR0nzZXouYUTw>
    <xmx:mvkga9KH_J1ary3vityZDc4w9B2J5NFMGIwpcaOQVPs5X3Zp51EHWA>
    <xmx:nPkga5rzEa5HRKZiNcxhXHstNPp2SF4PTGkaWxu_78wHpmBmAVJzEvQD>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4179CF8009E; Tue, 15 Dec 2026 03:26:01 -0500 (EST)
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
Date: Tue, 15 Dec 2026 09:25:41 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Marek Vasut" <marek.vasut@mailbox.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>
Cc: "Rob Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-usb@vger.kernel.org
Message-Id: <394c0e3b-a3d5-41ff-85b3-9cc42b10f23f@app.fastmail.com>
In-Reply-To: <630bf24c-dcb4-4899-ac8b-fea9b255d28a@mailbox.org>
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
 <6bea35a4-280d-4bd9-942c-ef87fb578590@app.fastmail.com>
 <05e028fa-bdf9-4dcd-826f-65dde16420c4@mailbox.org>
 <adfb3cee-aaa0-4ba7-9c74-09e5e9b17bab@app.fastmail.com>
 <630bf24c-dcb4-4899-ac8b-fea9b255d28a@mailbox.org>
Subject: Re: [PATCH v9 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car Gen5 DWC3
 xHCI USB controller
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Marek,

On Tue, Dec 15, 2026, at 01:57, Marek Vasut wrote:
> On 12/14/26 9:25 AM, Geert Uytterhoeven wrote:
>> On Sun, Dec 13, 2026, at 15:22, Marek Vasut wrote:
>>> On 12/13/26 12:14 PM, Geert Uytterhoeven wrote:
>>>>> +  clocks:
>>>>> +    maxItems: 1
>>>>
>>>> According to the documentation, there are four clock inputs: two bus
>>>> clocks (which are always-on, so can be ignored?), the programmable
>>>> USB suspend clock, and the external reference clock input.
>>>>
>>>> Missing clock-names: "usbssp" and "usbrefclk"?
>>>
>>> Documentation/devicetree/bindings/usb/snps,dwc3.yaml suggests
>>> [bus_early, ref, suspend] , but SCMI does not provide any of those
>> 
>> DWC3 on R-Car X5H has separate AXI and APB bus clocks.
>> OK, so "ref" and "suspend" for the other two.
>> 
>>> clocks, it provides the abstract SCMI clock 336..339, one for each
>>> controller instance.
>> 
>> SCMI is not hardware description, and those abstract clocks don't even
>> map to the real bus and suspend clocks inside the firmware, so Linux
>> will happily disable the suspend clock as it seems unused...
>
> I know, and ... that leads me to a follow up question, do we want to 
> retain the plain SCMI support (with single clock) or support only the 
> remap (with four clocks)? I think the later is better?

The "plain SCMI support" does not describe the hardware, and will
change.  How many DT binding variants do you want to support for the
same hardware?

>>>>> +examples:
>>>>> +  - |
>>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>>> +
>>>>> +    usb@c8800000 {
>>>>> +        compatible = "renesas,r8a78000-dwc3", "renesas,rcar-gen5-dwc3";
>>>>> +        reg = <0xc8800000 0x100000>, <0xc9c54000 0x2000>;
>>>>> +        reg-names = "dwc3", "glue";
>>>>> +        clocks = <&scmi_clk 336>;
>>>>> +        interrupts = <GIC_SPI 795 IRQ_TYPE_LEVEL_HIGH>;
>>>>> +        phys = <&usb30_phy>, <&mp_phy 2>;
>>>>> +        phy-names = "usb2-phy", "usb3-phy";
>>>>> +        power-domains = <&scmi_devpd 16>;
>>>>> +        resets = <&scmi_reset 336>;
>>>>
>>>> The SCMI clocks, power-domains, and resets do not match the hardware.
>>>> FTR, current SCMI implementations do not provide the USBSSPCLK_HSCN_USB
>>>> clock :-(
>>>
>>> Maybe the USBSSPCLK_HSCN_USB can be handled in the remap driver ?
>> 
>> Yes it can, just like on MP-PHY (see "[PATCH 10/19] clk: renesas:
>> r8a78000: Add MP-PHY clocks" sent by PM).
>
> It seems we might have a problem with the remap driver though. In case 
> of the remap driver, the module clock gating is handled in the power 
> domain, while in the aforementioned example case, the module clock 
> gating is handled in the clocks. The dwc3 driver requires the module 
> clock to be ungated early in probe, which it achieves by enabling the 
> clocks in its probe function ; but with clocks ungated via power domain, 
> I think the driver needs to be patched to force-enable the power domain 
> early on too ? Is there some mechanism to achieve this (we cannot enable 
> and use runtime PM since not all of the components used in runtime 
> resume are initialized yet) ?

If a driver needs to work on a variety of platforms, and power
management is abstracted using Runtime PM on at least one of these
platforms, it must start the device using pm_runtime_resume_and_get()
before accessing any hardware components.  Manual clock control only
won't do.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
