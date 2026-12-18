Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586168;
	b=thT9Z0CZV0P9GFY6runT/LDSZzoZ4PHlwI0Zz+NLWFqT4K2KtlFehNylM2D1Wu/Ad+DW
	 HRUGB2BJm8Gq13ydq3gyBA21DZGjiPv3zoWMfyyCmhOWe/8Ci2udohWNIb3slhKXXx4Bb
	 fnTJ8b/JSxg4p14UQr3YG+RRqmqx5VPW3bcLnZXbcLziVwmpoB6AJg9ZP18m1JStC8tFZ
	 hq5rtgEfLIJUMHncLXdrETyUDTma1/n1Hvtpu9NHVCJvkBahrC+zNhEsXh15aIMchOHG2
	 2KuDqzd7ldgtGcPtocB/9q+vCAxJlhiMucoylW6E8I5HfSgNRlicaKlN1r8fLq/ZcMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586168;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=7WKvSMBsKE74xWfgbGeCEBDrIymy1iIC4jcJSBGDOdA=;
	b=u42vOSPh7y2UHjvRvQk4zf08UQKM7Kt7sfqzHmaHAuUO/qFt3pQ+AWa6pzWhTL1rFSeA
	 pXIOrmc6nveQKXH4+OKhk6p53BlzaYvvvjmDdYBVrk2OasWl9qv89XfajapjKan+GmeYp
	 96PFfnO7L+98FM54jvLRJdSrYWVD7G/JMZgk6WK3TT0k7vTvHX9RO8aJDZRAsUG28VfWH
	 1f75gfFpTf/U0Q8TA86KXMySziqKLclfRfAXsCA4bV+zYEcmWq80LYo/j+0Ul5TQIkEE9
	 jOVUdHYAcvhCaQt2ropL2kyuqylxSY67JAjA4Bdmqjg6t7G1Up9jUQBIzUb7K/UU8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=YzbmF9bR;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC81B606A32D;
	Fri, 18 Dec 2026 09:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC81B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=YzbmF9bR
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jrMmb34b3zKnhK;
	Fri, 18 Dec 2026 10:29:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797586159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7WKvSMBsKE74xWfgbGeCEBDrIymy1iIC4jcJSBGDOdA=;
	b=YzbmF9bRuEfbdDQNuvaFnlZljo4bR1TfT4nBeOwnqQgcLcJNzAwS/x0+pFMyRffKHU6BKP
	qUii9JZxvKS2E8QLO6BVE6d2dUSc4Qv5eFMl3R2KrjYsvzImSCfXwqOHvpufbAbigWYIIv
	2kb7MT+tt/dDWO9imgbT7WvqUo6F4Ia2jpB5NyDyNOfQ8vmQB8Cq1ztb9sq1INEEoZm4SW
	fIW/TJl/cOn715vaavJNLFIcNeWYGaaU8JPnJi1mndtrQjJwusQrTGr+bh8afOwUKsgoqG
	uwSTfqv3iBYtJubrgWF5JXJBPPsWrSSnitwzFczCOUczuJlSU005iTie7NC+QA==
Message-ID: <21e539a4-e6f5-4e25-ae76-a64c8abb5d5a@mailbox.org>
Date: Fri, 18 Dec 2026 10:29:16 +0100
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
Subject: Re: [PATCH v2] usb: dwc3: dwc3-generic-plat: Assure PD enabled during
 probe
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
References: <20261215184617.332050-1-marek.vasut+renesas@mailbox.org>
 <ayR5X2YQTiL_x8uO@vbox>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <ayR5X2YQTiL_x8uO@vbox>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 444c362f8efdc6470e1
X-MBO-RS-META: 9w43tazo8ueubkbadak39u3aubywtnte

On 12/18/26 1:11 AM, Thinh Nguyen wrote:
> On Tue, Dec 15, 2026, Marek Vasut wrote:
>> The dwc3_generic_probe() currently toggles reset with controller power
>> domain and clock disabled, which means the reset has no effect on some
>> SoCs. Change the dwc3_generic_probe() function in such a way, that the
>> power domain in which the controller is located is powered on first, the
>> clock are enabled second, and finally the reset is toggled third. Since
>> the dwc3_core_probe() does its own power domain handling, disable the
>> power domain again before calling dwc3_core_probe(). Since the driver
>> is not fully initialized when the first pm_runtime_resume_and_get() is
>> called, make sure the runtime pm .suspend/.resume/.idle callbacks handle
>> this partly initialized state simply by doing nothing. A proper runtime
>> pm behavior is invoked only when the dwc3_core_probe() ran.
>>
>> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>> ---
>> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
>> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>> Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
>> Cc: linux-kernel@vger.kernel.org
>> Cc: linux-renesas-soc@vger.kernel.org
>> Cc: linux-usb@vger.kernel.org
>> ---
>> V2: - Disable runtime PM if pm_runtime_resume_and_get() fails
>>      - Move dwc3g->num_clocks = ret below devm_clk_bulk_get_all_enabled()
>> ---
> 
> Can you address Sashiko's review? They seem valid.
It is in the pipeline, and I'll also do a V2 a bit differently.
