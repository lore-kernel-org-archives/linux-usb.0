Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585544;
	b=sH8Xsio9BMf23TWTfrPWa6WjgBTGlmewuCtxDbpQkcDvRbIGw+etPySrvw/WltA5MiIP
	 FOzXTAm1Tqvoce+1esWSCG6Jh+dH5D1CDeBxNxuJH9L6bQxOw1ZIJ6tLLpikpu15oxB/0
	 a3xU92rn0rZ7aHjyGQi0PDllZHV9FbSfkAKpqgsTckduJ4FLCJXu/+ZxwgwLITcT36lLc
	 Lc9n4H0o05EnOoYImK9o92OYUz+F0FEqokbxDokcyUFNXL7aHJg2eLax6O3iljtCHSOm9
	 tQAaly1IGK2M2AVGvqQDEhWF1pTgHGlpDX/uOS4GVFc7kS3+D6kqXskbQO1Ieie04Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IMqendxp46CktDwjlUo6r86M0Y2Q1tN9BjMBhTLeWnU=;
	b=joeU95pK67wbE0s1TuVA4XNGeVtys8CWZha7TdQVMDMAhCsvL2ilg/lkmtuzJxTBZKzd
	 Rd2UpSrRdter8LlAEY5DjywDn15+CcssdYRIhOyH6h4zaNNoSxlgbFlt73fOBFjRba9Gx
	 WWZj8hgJq/wC8aeOu6/HvPSIOvO2K5SJXQnZV/lXMj0Senbyk1u+BjIrn9O+PamKfgG7x
	 97C5EvjbGHj0nbqilV/wB8BiyExfM/r6NxCRmkZPLn0PcWdaNI5OmwILNfsJ7G6vmaZ9N
	 2GoH0RUBRIisCUePVHFbMeJPKEQmx51nOsI4216erj2UQb+vbCwXM7aYtFpLmmRuK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6dIIUVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999B3606A31F;
	Tue, 29 Dec 2026 23:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6dIIUVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3631F1F000D9;
	Tue, 29 Dec 2026 23:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585544;
	bh=IMqendxp46CktDwjlUo6r86M0Y2Q1tN9BjMBhTLeWnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X6dIIUVpZAjRNdkFVHNFYpqX4kXdQnq2o9gCkzEIajsX01iNtaxs53m30SZrZyJQe
	 hEYmgl3CE83U5XwgqgZIqE6B8GrVE7LYWpitU4TBLKeJpDiRDYUjJ6wk7K8oPhKXZI
	 rJS1dkZBn+ZRCk2YK8uV3jauiRZug577Pu6mv51L+C4vExrJo/V1KHGd+j62op1/Fm
	 QDVbCRaB7eQ4bg2bDf+0Uog0dhitBnIF3HBoWRDaOCXNgJ+U0ov3Du1KriQQ1KNw9O
	 Y/K8FrrBgI8/z45jeWUySRXfFR9bu2nSG+tCFoNzNHJ+ldCAwXvfmQng5B2eZAhnZ/
	 TjkjNmKnP8nlg==
From: Jakub Kicinski <kuba@kernel.org>
To: marek@vanilla.pl
Cc: Jakub Kicinski <kuba@kernel.org>,
	bjorn@mork.no,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net] net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm ID
Date: Tue, 29 Dec 2026 15:05:19 -0800
Message-ID: <20261229230518.2448952-2-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261218234326.2473304-1-marek@vanilla.pl>
References: <20261218234326.2473304-1-marek@vanilla.pl>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email says "AI says the commit message is ambiguous, could you respin
and either change the code or update the commit msg?"
---
net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm ID

This adds a products[] entry for the ASKEY WWHC050 (Qualcomm MDM9635) LTE
module when it enumerates with the generic Qualcomm 05c6:9026 ID. The entry
binds interface 6 (RMNET) with the "set DTR" quirk. The commit message says
the module forwards no traffic unless DTR is set.

> diff --git a/drivers/net/usb/qmi_wwan.c b/drivers/net/usb/qmi_wwan.c
> index e9873dc1d531e..ee7924d15248a 100644
> --- a/drivers/net/usb/qmi_wwan.c
> +++ b/drivers/net/usb/qmi_wwan.c
> @@ -1126,6 +1126,7 @@ static const struct usb_device_id products[] = {
>  	{QMI_FIXED_INTF(0x05c6, 0x9022, 2)},
>  	{QMI_QUIRK_SET_DTR(0x05c6, 0x9025, 4)},	/* Alcatel-sbell ASB TL131 TDD LTE (China Mobile) */
>  	{QMI_FIXED_INTF(0x05c6, 0x9026, 3)},
> +	{QMI_QUIRK_SET_DTR(0x05c6, 0x9026, 6)},	/* ASKEY WWHC050 (Qualcomm ID) */

[Severity: Low]
This isn't a bug, but does the DTR quirk change anything for this device?

The only difference between qmi_wwan_info_quirk_dtr and qmi_wwan_info is
.data = QMI_WWAN_QUIRK_DTR. That flag is only read in qmi_wwan_bind():

drivers/net/usb/qmi_wwan.c:qmi_wwan_bind() {
    ...
	 * There are also chipsets with the same "set DTR" requirement
	 * but without USB3 support.  Devices based on these chips
	 * need a quirk flag in the device ID table.
	 */
	if (dev->driver_info->data & QMI_WWAN_QUIRK_DTR ||
	    le16_to_cpu(dev->udev->descriptor.bcdUSB) >= 0x0201) {
		qmi_wwan_manage_power(dev, 1);
		qmi_wwan_change_dtr(dev, true);
	}
    ...
}

The descriptor dump in the commit message shows:

    D:  Ver= 2.10 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1

That means bcdUSB is 0x0210, so the bcdUSB check is already true. A plain
QMI_FIXED_INTF(0x05c6, 0x9026, 6) entry would also call
qmi_wwan_change_dtr(dev, true) when interface 6 binds.

Because of that, this part of the commit message doesn't seem to explain
the choice of macro on current kernels:

    The RMNET interface needs DTR set. Without it the data call connects
    and ARP and DHCP towards the module work, but no traffic is forwarded
    to or from the network.

Was the failure without DTR seen on an older kernel without the bcdUSB
check, or did it have a different cause?

The same module under its ASKEY ID is also listed without the quirk:

	{QMI_FIXED_INTF(0x1690, 0x7588, 4)},    /* ASKEY WWHC050 */

Would QMI_FIXED_INTF() be the better fit here, so both entries for this
module are handled the same way? If the quirk is meant to cover firmware
that reports bcdUSB 2.00, could the commit message say so instead?

>  	{QMI_FIXED_INTF(0x05c6, 0x902e, 5)},
>  	{QMI_FIXED_INTF(0x05c6, 0x9031, 5)},
>  	{QMI_FIXED_INTF(0x05c6, 0x9032, 4)},
-- 
pw-bot: cr
