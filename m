Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464596;
	b=j0jK31YeF+Q00Uwx/R2qDOKrEf3oYXlotuUCW4jAbBI4g5nVsUbPPord+ukgSpUBriiP
	 51mBHV1ITePMOVbeBQWQs/6tYs9SXWrBDT9lviyV74Y6OlBPGnx9RzWO7ZUZdjxXzwhh0
	 Y6sSN12pnYK/9SYFPRfgyfqAZGfepBTWC+CZLHyr2M7C1SLZaDUw+04Q/nQmDorSyhqLk
	 M7GbtDUiKkIDBx7Lgtce2YVboTDve+fiEAO8+Z+Np/DzmhHdmOXwAkpjCrQbHFQn4uoWU
	 Rb1Kv3jSogdSbFKTzvrjIgPDmWGyiNxK6jrgovW9gI8027qjkBlhee8vQtyd9aefRFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464596;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JcYuXegByZ93XaYtX/phTFc1cLH0RFZm/K9GAN+kR78=;
	b=3o7a07d+zQjgzdUMjYf13USND1it8KINUT71qjKSQztakXrLmZUjkcSvhAMnT6lQEV+G
	 Y+1cgsJNGua9bSdleKky2bbrZV60Obdkp86G2PG+95anSy2RMH4RbUQv8LJtM00OTKpW4
	 QDXOVa7vtryyXP+aPJyjuw+Smnf9SZo7LXgqJxLN7dV5t7lCarleGTgTO/pZ1A8wc1iN/
	 nh7ve+5aNfl12aklFmj7yYnkE8DfbQpNA1vkBkIThXbR8ths/YtwsyrELV+kuW4w1pv6E
	 lFDyfjgK1ym4q8dkOPURx41Ohrv3lxH3qmZW6hDbRhIK9S62COFvneyTkZAyRMkV5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FLO7rIBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B147606A31F;
	Mon, 28 Dec 2026 13:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FLO7rIBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957121F000D9;
	Mon, 28 Dec 2026 13:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798464596;
	bh=JcYuXegByZ93XaYtX/phTFc1cLH0RFZm/K9GAN+kR78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FLO7rIBV/UZAoVkW2zlY5ZFP8PBbhfqh+yKGEE0CR2qmSQ1/dLExWinqCfE2XUNkc
	 sraWTxIjLlrf0NPXXg5T9r02VGvkJXWEwz2iZwed1IYPGcTrPRmq6EDJnqwVHWd+h2
	 cEdMp2Rmok+3vUhkoKCFUjK06aD40ZlMlSh3Fd98=
Date: Mon, 28 Dec 2026 14:30:29 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [GIT PULL] USB/thunderbolt driver updates for 7.5-rc1
Message-ID: <2026122811-racing-defiling-a29f@gregkh>
References: <azJjrTkZsC-gsciS@kroah.com>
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
In-Reply-To: <azJjrTkZsC-gsciS@kroah.com>

On Mon, Dec 28, 2026 at 02:27:09PM +0100, Greg KH wrote:
> All of these have been in linux-next for a while, with merge conflicts
> only, which I'll send separately from this pull request to help with the
> resolutions.

There are a number of tiny merge conflicts with your current tree here,
that linux-next has turned up over the past weeks.  Here's the links to
the threads about this:

  - This is the "biggest" conflict, with the acpi tree:
	https://lore.kernel.org/r/axbjAoMbHVuGtNJS@sirena.org.uk

  - Here is the conflict with the qcom tree:
	https://lore.kernel.org/r/axbi8Z2liwL0t9Y9@sirena.org.uk

  - Here is the conflict with the devicetree tree:
	https://lore.kernel.org/r/awXPxgFucDwZGns_@sirena.org.uk


And here's the whole merge resolution all at once, if you don't want to
go and dig through those lore links to try to figure it all out.  If you
want me to provide a merge point with this fixed up, I'll be glad to do
so:


diff --cc Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 9158d04621c3,90dc104e4475..000000000000
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@@ -144,19 -132,6 +144,17 @@@ allOf
          - '#size-cells'
        properties:
          ports: false
- 
- allOf:
 +  - if:
 +      properties:
 +        compatible:
 +          contains:
 +            const: qcom,qcm2290-eud
 +    then:
 +      required:
 +        - qcom,tcsr-reg
 +    else:
 +      properties:
 +        qcom,tcsr-reg: false
  
  additionalProperties: false
  
diff --cc Documentation/devicetree/bindings/usb/ti,usb8041.yaml
index 74021d13a43a,a7ce487090a2..000000000000
--- a/Documentation/devicetree/bindings/usb/ti,usb8041.yaml
+++ b/Documentation/devicetree/bindings/usb/ti,usb8041.yaml
@@@ -17,8 -16,10 +17,12 @@@ allOf
  properties:
    compatible:
      enum:
 +      - usb451,8025
 +      - usb451,8027
+       - usb451,8040
+       - usb451,8041
+       - usb451,8042
+       - usb451,8043
        - usb451,8140
        - usb451,8142
        - usb451,8440
diff --cc drivers/usb/core/usb-acpi.c
index d12eda176034,f1462327334b..000000000000
--- a/drivers/usb/core/usb-acpi.c
+++ b/drivers/usb/core/usb-acpi.c
@@@ -326,18 -462,8 +462,24 @@@ static struct acpi_device *usb_acpi_fin
  	return usb_acpi_get_companion_for_port(port_dev);
  }
  
 -static struct acpi_device *usb_acpi_find_companion(struct device *dev)
 +static struct acpi_dev_type usb_dev_acpi_dev_type = {
 +	.dev_type = &usb_device_type,
 +	.find_companion = usb_acpi_find_companion_for_device,
 +};
 +
 +static struct acpi_dev_type usb_port_acpi_dev_type = {
 +	.dev_type = &usb_port_device_type,
 +	.find_companion = usb_acpi_find_companion_for_port,
 +};
 +
 +void usb_acpi_register(void)
  {
++	acpi_handle xhc1;
++
++	if (x86_apple_machine &&
++	    ACPI_SUCCESS(acpi_get_handle(NULL, "\\_SB.PCI0.XHC1", &xhc1)))
++		usb_acpi_apple_detect_ssp(xhc1);
++
  	/*
  	 * The USB hierarchy like following:
  	 *
