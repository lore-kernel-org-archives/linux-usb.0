Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.253.228.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686113;
	b=PniOQ668xieVKTPLf3YCBe3NijSA4gfjYt9La+DJP5VmDKHn9pWS9ptisABU4dvbp+wF
	 /LHuhQuVRmW10WfjRfp+O6v73YM4XV2GAqr8Tn8zaWuESAEXFVtXleghEKFjq7KVXFokK
	 67/PrvNCxeKddX7IhNCToHIjY+Zjl1VQwsTBq1CYYjrgvbp4K7PpmiMAA+IwWnfSdrxyt
	 9nMfV3xKGrpX1BbOc+ASc3coFrvjDlv3J52tmfhYC/RX+88+5o3+sDrB99vjzZ9/RG4v4
	 ljj1g4VnnauRicG1hrXcv2zdM0HOO1NfqsabuCHE4beLCHUf9XTEsB7+li/3nnXihxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686113;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-purgate-server:X-purgate-type:
	 X-purgate:X-purgate-size:X-purgate-ID;
	bh=CnISrz67yUIZINnCy03OxE3UPlmeYFUWTBrGEEYsJxk=;
	b=qlemG8kBrJ01phFshno0JPqOZBdBCxis6TRK6zvRG6Rlgp4n/ld34wwwtWcQebovrJYw
	 /EczwE7L3g0yKs13sLVLq4Y4j4Uj8CjZhj6eb0sMK+fR2JnAhAmXDV3qn7ys2CHNk0eSh
	 EeAB6vYtS3ICCmUiWyscBJwjLqJtQ/lr4IPR+QauEFM+N/hDZ1gelL8FPsDYDOlTzs8CK
	 p4AQEbW35jJOV9cMBYngVl/N45Ss8Zs4EwQc1p2SKQyMrgx1bAFOb4+2IgkM3xw4uVap8
	 zI+FP+N1xJGNl4Fv73xV0kY6MO7+xMhighvJkwRM7RnT1LkZ6ZWc7GeDOU3/8ZQOz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arcor.de;
	spf=pass smtp.mailfrom=arcor.de;
	dkim=pass header.d=arcor.de header.i=@arcor.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=ei9TwS1q;
	arc=none smtp.remote-ip=145.253.228.165
Received: from mr5.vodafonemail.de (mr5.vodafonemail.de [145.253.228.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988AD606A333;
	Sat, 19 Dec 2026 13:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=arcor.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arcor.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arcor.de header.i=@arcor.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=ei9TwS1q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arcor.de;
	s=vfde-mb-mr2-23sep; t=1797686103;
	bh=CnISrz67yUIZINnCy03OxE3UPlmeYFUWTBrGEEYsJxk=;
	h=Date:From:To:Subject:Message-ID:References:Content-Type:
	 In-Reply-To:From;
	b=ei9TwS1q9mfCgHRhCd86NilogOT1S9ZS3XYNDLf5vAFDvhZePi8GWTKxP6vKhh4p2
	 mT2a8LZ3+S9V5VnWKfNO6cgBYIdRPnobIYnSwtuy4tVSmy6B4bR+gOSBW1zIjIPVCH
	 jy0PVyY9UU5viRDIu0ZXndT+koVuB6D0nIrDjp9w=
Received: from smtp.vodafone.de (unknown [10.5.0.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by mr5.vodafonemail.de (Postfix) with ESMTPS id 4js4kb0vJRz3sTqw;
	Sat, 19 Dec 2026 13:15:02 +0000 (UTC)
Received: from arcor.de (p3ee2cb09.dip0.t-ipconnect.de [62.226.203.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.vodafone.de (Postfix) with ESMTPSA id 4js4k51Thdz99MX;
	Sat, 19 Dec 2026 13:14:34 +0000 (UTC)
Date: Sat, 19 Dec 2026 14:14:26 +0100
From: Reinhard Speyerer <rspmn@arcor.de>
To: Marek Figielski <marek@vanilla.pl>
Cc: =?iso-8859-1?Q?Bj=F8rn?= Mork <bjorn@mork.no>, netdev@vger.kernel.org,
	linux-usb@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm
 ID
Message-ID: <ayaDMm8I1B2PKNU7@arcor.de>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218234326.2473304-1-marek@vanilla.pl>
X-purgate-server: smtpa05
X-purgate-type: clean
X-purgate: clean
X-purgate-size: 3491
X-purgate-ID: 155817::1797686102-208DBC4E-DDE76F44/0/0

On Sat, Dec 19, 2026 at 12:43:26AM +0100, Marek Figielski wrote:
> Add the ASKEY WWHC050 (Qualcomm MDM9635) LTE module as built into the
> ASUS 4G-AC53U router. This variant enumerates with the generic Qualcomm
> 0x9026 product ID instead of the ASKEY 1690:7588 ID that is already
> supported, using this composition:
> 
> DIAG + ADB + MODEM + MODEM + RMNET
> 
> The RMNET interface needs DTR set. Without it the data call connects
> and ARP and DHCP towards the module work, but no traffic is forwarded
> to or from the network.
> 
> The existing QMI_FIXED_INTF(0x05c6, 0x9026, 3) entry belongs to another
> composition using this product ID. It does not match this module, where
> interface 3 is a CDC data interface.

Hi Marek,

this is yet another case where the device vendor modified the original
Qualcomm composition without also changing VID/PID.

According to the .inf files available from
https://github.com/qualcomm/qcom-usb-kernel-drivers the original
composition has no interface 6 so the patch should not cause any
problems with devices using the original Qualcomm composition.

Regards,
Reinhard

> 
> T:  Bus=01 Lev=01 Prnt=01 Port=00 Cnt=01 Dev#=  2 Spd=480  MxCh= 0
> D:  Ver= 2.10 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1
> P:  Vendor=05c6 ProdID=9026 Rev=ff.ff
> S:  Manufacturer=Android
> S:  Product=Android
> S:  SerialNumber=xxxxxxxxxxxx
> C:* #Ifs= 7 Cfg#= 1 Atr=80 MxPwr=500mA
> A:  FirstIf#= 2 IfCount= 2 Cls=02(comm.) Sub=02 Prot=01
> A:  FirstIf#= 4 IfCount= 2 Cls=02(comm.) Sub=02 Prot=01
> I:* If#= 0 Alt= 0 #EPs= 2 Cls=ff(vend.) Sub=ff Prot=ff Driver=(none)
> E:  Ad=81(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> E:  Ad=01(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> I:* If#= 1 Alt= 0 #EPs= 2 Cls=ff(vend.) Sub=42 Prot=01 Driver=(none)
> E:  Ad=02(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> I:* If#= 2 Alt= 0 #EPs= 1 Cls=02(comm.) Sub=02 Prot=01 Driver=cdc_acm
> E:  Ad=84(I) Atr=03(Int.) MxPS=  10 Ivl=32ms
> I:* If#= 3 Alt= 0 #EPs= 2 Cls=0a(data ) Sub=00 Prot=00 Driver=cdc_acm
> E:  Ad=83(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> E:  Ad=03(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> I:* If#= 4 Alt= 0 #EPs= 1 Cls=02(comm.) Sub=02 Prot=01 Driver=cdc_acm
> E:  Ad=86(I) Atr=03(Int.) MxPS=  10 Ivl=32ms
> I:* If#= 5 Alt= 0 #EPs= 2 Cls=0a(data ) Sub=00 Prot=00 Driver=cdc_acm
> E:  Ad=85(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> E:  Ad=04(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> I:* If#= 6 Alt= 0 #EPs= 3 Cls=ff(vend.) Sub=ff Prot=ff Driver=qmi_wwan
> E:  Ad=88(I) Atr=03(Int.) MxPS=   8 Ivl=32ms
> E:  Ad=87(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> E:  Ad=05(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
> 
> Signed-off-by: Marek Figielski <marek@vanilla.pl>
> ---
>  drivers/net/usb/qmi_wwan.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/usb/qmi_wwan.c b/drivers/net/usb/qmi_wwan.c
> index e9873dc1d..ee7924d15 100644
> --- a/drivers/net/usb/qmi_wwan.c
> +++ b/drivers/net/usb/qmi_wwan.c
> @@ -1126,6 +1126,7 @@ static const struct usb_device_id products[] = {
>  	{QMI_FIXED_INTF(0x05c6, 0x9022, 2)},
>  	{QMI_QUIRK_SET_DTR(0x05c6, 0x9025, 4)},	/* Alcatel-sbell ASB TL131 TDD LTE (China Mobile) */
>  	{QMI_FIXED_INTF(0x05c6, 0x9026, 3)},
> +	{QMI_QUIRK_SET_DTR(0x05c6, 0x9026, 6)},	/* ASKEY WWHC050 (Qualcomm ID) */
>  	{QMI_FIXED_INTF(0x05c6, 0x902e, 5)},
>  	{QMI_FIXED_INTF(0x05c6, 0x9031, 5)},
>  	{QMI_FIXED_INTF(0x05c6, 0x9032, 4)},
> -- 
> 2.53.0
> 
