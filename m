Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069371;
	b=Fdh0QptZAxvNJapnCsiFEqeoZSrbopniuB645UJ/wLJl0CxSwvmbWpMZeHqWOjZrXS0G
	 3oPQ/M8/w7BusgO2s8Qh+2wAJol3pxcCmQ0HEhs2CKN3eOFKccHKJ0nqnrcgQ7cREWOPv
	 Iz3mdmGJ+atbmkxLICKcBfvnOMRhq5GgLu1LGeAsYDBxL6O+V06sBXRgXJSJtWHrTkt5p
	 giPDdt1hD+BCKq4uRYgOBoBHM+RsBS8MzZ0YF/4UXPyg1DU4R+LN0cfglAJYRTmYG9kTr
	 8WMGVzl2wwA86YZkDLN4q935tHpJzk9R0h9LwG5F6lsYs0ncPNeoNATgu2Ze2s8UZ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069371;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=K/xJm1w7EmJq9K7GS4gpkpIT43s/+7Y+A5ORRuvEly0=;
	b=cFdFHjiOTk4e4kO7g41Tnwgq72N+SZNF9btgE75lRnXKuWRV6S8OEJ9ror6iXDPJhvgo
	 WmtBJ55fJmuPWPS7q+romYey2XwSaJUSfvFEL5T/jXxw74xOLEfCcbN0zCFonZZLesjDb
	 tnYGiGvPRYI7hyszkdG0rfjlEwpwoLl5+7delj9feiQGMjzt+H7/k37j9J+WnNcTptAUf
	 sNC5a54rcb6mLQzbc9BAeR9qL/TW0lxtiJYAKbzEvZbsGfkzkSIjYOZLNDGr3LYUvdHoH
	 khXVBitsefG5BCPeKzPR3W7cAIV5oDcAW70H5J48g1zX6dW0f6rHY7zToWf9zDDCi2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kdMmKbPv;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595F3606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 23:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kdMmKbPv
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jvpT2558mzKmct;
	Thu, 24 Dec 2026 00:42:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798069366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K/xJm1w7EmJq9K7GS4gpkpIT43s/+7Y+A5ORRuvEly0=;
	b=kdMmKbPvQamit327YXSdZWfAFvTrbsHYMzEwc1GexGzXxe/BucXzWR9buoERhG/Uh+1ORf
	qCmSv79WP6WIIdh0vVKmKAWhtxZy+93d6lpI67CZwCnFpLJQ1phWrVhDbv4RqQp9Xu9KlT
	uEkghZq56aIpF5z15LB0tbU16iNFKK+INgE32wa8EIMxs5GoW8rkZbOh3SdoMTPVSN2BWA
	Fg2SUh0aNrCfi11MMXpAg542H0AWBTDa3Yh4wYzmWwvGHoDWJLgjAYhSZEZoXlfezRORw5
	ZDcM+LbHbclwZMKNSWTjQnLUyzTBmlNgW8sDE3SznbVECXP/mSQjmGqIQo4zxw==
Message-ID: <3c846be5-c101-44de-b9e1-a29c7f625060@mailbox.org>
Date: Wed, 23 Dec 2026 23:25:14 +0100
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
Subject: Re: [PATCH v4] usb: dwc3: dwc3-generic-plat: Assure PD enabled during
 probe
To: linux-usb@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com, Thinh Nguyen <Thinh.Nguyen@synopsys.com>
References: <20261219191647.84026-1-marek.vasut+renesas@mailbox.org>
 <sashiko-outbox-279790@kernel.org>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <sashiko-outbox-279790@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 9efa655be0b6ff73d90
X-MBO-RS-META: ki1jpqksbg1ttfdwoeiek5a1bcdrzj8h

On 12/19/26 8:31 PM, sashiko-bot@kernel.org wrote:

Hello Thinh,

are any of the remaining findings below actually valid ?

Thank you for your help !

> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] usb: dwc3: stale drvdata runs runtime PM on failed
>    dwc3_core_probe()
> - [Medium] usb: dwc3: async pm_runtime_put() race and devres inversion
>    on err_pm
> - [Low] usb: dwc3: asymmetric undocumented RPM ownership in
>    dwc3_core_probe()
> - [Low] usb: dwc3: commit message omits dwc3_core_probe() runtime PM
>    change
> - [Low] usb: dwc3: missing Fixes trailer for commit e0b6dc00c701
> --
> 
> commit 712502e0f498cc31098550e2c67336a5f430f797
> Author: Marek Vasut <marek.vasut+renesas@mailbox.org>
> 
>> usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
>>
>> The dwc3_generic_probe() currently toggles reset with controller power
>> domain and clock disabled, which means the reset has no effect on some
>> SoCs. Change the dwc3_generic_probe() function in such a way, that the
>> power domain in which the controller is located is powered on first,
>> the clock are enabled second, and finally the reset is toggled third.
>>
>> Since the driver is not fully initialized when the first
>> pm_runtime_resume_and_get() is called, make sure the runtime pm
>> .suspend/.resume/.idle callbacks handle this partly initialized
>> state simply by doing nothing. A proper runtime pm behavior is
>> invoked only when the dwc3_core_probe() ran.
>>
>> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> 
> [Severity: Low]
> Should the commit message also mention the change to dwc3_core_probe() in
> drivers/usb/dwc3/core.c?  The patch alters shared core probe runtime PM
> handling when runtime PM is already enabled, while the message only
> describes dwc3_generic_probe() and its callbacks.
> 
> [Severity: Low]
> This fixes a reset, clock, and power-domain ordering bug in
> dwc3_generic_probe().  Should this include:
> 
>    Fixes: e0b6dc00c701 ("usb: dwc3: add generic driver to support flattened")
> 
>> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
>> index 46d793d20576c..05b7eca0ee331 100644
>> --- a/drivers/usb/dwc3/core.c
>> +++ b/drivers/usb/dwc3/core.c
> 
> [ ... ]
> 
>> @@ -2431,11 +2432,14 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
>>   	mutex_init(&dwc->mutex);
>>   	mutex_init(&dwc->connect_mutex);
>>   
>> -	pm_runtime_get_noresume(dev);
>> -	pm_runtime_set_active(dev);
>> +	if (!rpm_enabled) {
>> +		pm_runtime_get_noresume(dev);
>> +		pm_runtime_set_active(dev);
>> +	}
>>   	pm_runtime_use_autosuspend(dev);
>>   	pm_runtime_set_autosuspend_delay(dev, DWC3_DEFAULT_AUTOSUSPEND_DELAY);
>> -	pm_runtime_enable(dev);
>> +	if (!rpm_enabled)
>> +		pm_runtime_enable(dev);
>>   
>>   	pm_runtime_forbid(dev);
> 
> [Severity: Low]
> Does skipping pm_runtime_get_noresume() and pm_runtime_enable() here leave
> an undocumented cross-layer runtime PM ownership transfer?
> 
> When rpm_enabled is true, dwc3_core_probe() still calls pm_runtime_put(dev)
> unconditionally on success (consuming the caller's usage reference), and
> dwc3_core_remove() unconditionally disables runtime PM.  Neither
> drivers/usb/dwc3/glue.h nor dwc3_core_probe() documents that callers
> pre-enabling runtime PM must hand off both the reference on success and
> teardown on remove.  Keeping get/put balanced locally in each layer, or
> documenting this contract in glue.h, would make the exported API clearer.
> 
>> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
>> index 506e208742782..438eb687d4ab5 100644
>> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
>> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> 
> [ ... ]
> 
>> @@ -184,17 +199,26 @@ static int dwc3_generic_probe(struct platform_device *pdev)
>>   	probe_data.fixup_properties = plat_config->fixup_properties;
>>   	if (plat_config->init) {
>>   		ret = plat_config->init(dwc3g);
>> -		if (ret)
>> -			return dev_err_probe(dev, ret,
>> -					     "failed to init platform\n");
>> +		if (ret) {
>> +			dev_err_probe(dev, ret, "failed to init platform\n");
>> +			goto err_pm;
>> +		}
>>   	}
>>   
>>   core_probe:
>>   	ret = dwc3_core_probe(&probe_data);
>> -	if (ret)
>> -		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
>> +	if (ret) {
>> +		dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
>> +		goto err_pm;
>> +	}
>>   
>>   	return 0;
>> +
>> +err_pm:
>> +	pm_runtime_put(dev);
>> +err_rpm:
>> +	pm_runtime_disable(dev);
>> +	return ret;
>>   }
> 
> [Severity: Medium]
> Can the err_pm path either skip suspending the power domain or power it off
> before devres asserts resets and disables clocks?
> 
> pm_runtime_put() queues an asynchronous RPM_REQ_IDLE request, which the
> immediately following pm_runtime_disable() -> __pm_runtime_barrier() cancels
> if it acquires dev->power.lock first, leaving runtime_status at RPM_ACTIVE
> without running genpd_runtime_suspend().
> 
> If pm_wq runs first (or if pm_runtime_put_sync() is used here), the power
> domain is powered off before dwc3_generic_probe() returns and
> device_unbind_cleanup() runs devres_release_all() to assert resets via
> dwc3_generic_reset_control_assert() and disable dwc3g->clks, inverting the
> teardown order on SoCs that require power and clocks for reset.  Registering
> runtime PM teardown via devm before devm_clk_bulk_get_all_enabled() would
> preserve LIFO ordering and avoid the race.
> 
> [ ... ]
> 
>> @@ -238,17 +262,23 @@ static int dwc3_generic_resume(struct device *dev)
>>   
>>   static int dwc3_generic_runtime_suspend(struct device *dev)
>>   {
>> -	return dwc3_runtime_suspend(dev_get_drvdata(dev));
>> +	struct dwc3 *dwc = dev_get_drvdata(dev);
>> +
>> +	return dwc ? dwc3_runtime_suspend(dwc) : 0;
>>   }
>>   
>>   static int dwc3_generic_runtime_resume(struct device *dev)
>>   {
>> -	return dwc3_runtime_resume(dev_get_drvdata(dev));
>> +	struct dwc3 *dwc = dev_get_drvdata(dev);
>> +
>> +	return dwc ? dwc3_runtime_resume(dwc) : 0;
>>   }
>>   
>>   static int dwc3_generic_runtime_idle(struct device *dev)
>>   {
>> -	return dwc3_runtime_idle(dev_get_drvdata(dev));
>> +	struct dwc3 *dwc = dev_get_drvdata(dev);
>> +
>> +	return dwc ? dwc3_runtime_idle(dwc) : 0;
>>   }
> 
> [Severity: Medium]
> Can a failed dwc3_core_probe() leave drvdata set and let runtime PM suspend
> an already torn-down dwc3 instance?
> 
> dwc3_core_probe() publishes dwc via dev_set_drvdata(dev, dwc) mid-probe and
> never clears it on error.  When rpm_enabled is true, err_allow_rpm leaves
> runtime PM enabled and allowed, so pm_runtime_put(dev) at err_pm can race
> with pm_runtime_disable(dev):
> 
> CPU0                              kworker (pm_wq)
> dwc3_core_probe()
>    dev_set_drvdata(dev, dwc)
>    dwc3_core_init_mode() fails
>    dwc3_phy_power_off() / exit()
>    /* returns err, drvdata set */
> dwc3_generic_probe() (err_pm)
>    pm_runtime_put(dev)
>                                    rpm_idle()
>                                      dwc3_generic_runtime_idle()
>                                        ...
>                                          dwc3_generic_runtime_suspend()
>                                            dwc3_suspend_common(dwc)
>                                              dwc3_core_exit(dwc)
>                                                <-- double PHY teardown
>    pm_runtime_disable(dev)
> 
> If dwc3_core_init_mode() fails after dwc3_set_prtcap() sets
> dwc->current_dr_role to DWC3_GCTL_PRTCAP_DEVICE, dwc3_suspend_common() calls
> synchronize_irq(dwc->irq_gadget) and runs dwc3_core_exit() a second time,
> underflowing PHY power/init refcounts and regulator enables.  Clearing
> dev_set_drvdata(dev, NULL) on dwc3_core_probe() error paths (matching
> dwc3_core_remove()) would prevent the callbacks from touching failed state.
> 


-- 
Best regards,
Marek Vasut
