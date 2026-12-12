Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065608;
	b=rKrS0sfnD/vba01SK53BP7b6MOB6Vg5qDVD1egUwUCrn4OG5K+qTN+KqSWCX1hrlyBSy
	 J6/67j3qBj3msw99SPFNyLI6fMs2tYVKA58klY3exa70aP2sLwtil9xFC8azOaNcs+x1g
	 nWLMq3bLkQOxkgj5kHDct1/hpIj/vZ9go/IbzEAD56Ldrwyi2Pe21sW54wS1oZs9ox2Sg
	 34f51LVmGgy8cot57m771AUH9FGbflk5t76gp9AdrsbO5Jqw+bD0nPWfC0xmJQow1BsUh
	 faVS2YGMxEd5nh4zNp3ZJfnzDphbtSbHsTqS+IFgmRJklYQo4y75Sd/Lcvnx/Fjmg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=V6PnSNpR87iW53pIzeJmahL8lVEgU4iwTl0+XgA1zy8=;
	b=Uq04UIP31+iXhTBI3EwrK9T+U6F5Tl+XuNFNhSjdfZjZ1hwIz8TY5pGMgs6L/ouAl/JN
	 Q/POjrF4ll9xcnl+gDHc51AjTdaKbbDd3UZs4wzs0+xXvFB54dAlU2qtMrOpQzpmtHHF5
	 32VnMdoKfu0leKFNlZX3GaEDmNKiBnPUrc3dgUPRcGI0p3ujBGXrQxFp0ADmvc+MQbwI0
	 nhkgjtqnn1c2UcUPEWNS2UDaYuBxbTJ/3ehpqOalxhkZIS9g/St6UH6jlgpiTKjZcx8wR
	 coHXol2vnQ1mC25xn3ZAV6mjph8Q8GVcnEU5/oMTQYvVCa0uvb7UKHS4mWSRG7LXbGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq7uRnUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1EE60A2617;
	Sat, 12 Dec 2026 08:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq7uRnUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E4E1F0156A;
	Sat, 12 Dec 2026 08:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065607;
	bh=V6PnSNpR87iW53pIzeJmahL8lVEgU4iwTl0+XgA1zy8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jq7uRnUr//WeiWqXtu/3LFZpH4tDVqSlfBzzak9HomUCE/D00dVsD3skcNro8dRDW
	 hqceDn190T5iM7D4ST0ehhrHuwPlCb3V8Baw3/tVGBzoAFxKyYbRSaJjV5rlonI+WU
	 FWZRfa209hBfmbADihlqV8pcaahvnwDRQmdWbQPa9dSs9hv0FPRb1jF2v6nxTnmDNN
	 Rr5osuhWBBXgHC/36AfVQH/Oabhmk2wZbtCO36cVjPpAfNWIzF8smvh/l/ZEgjnMFF
	 zDZgQPeH1evGdqwkiASPVR2ya0ixZ2wKXuQaEKMOOH4Wf4s2yroKT+MEsy4ci62/AZ
	 8MFeFCUJ/6kKw==
Subject: Re: [PATCH net-next v11 08/12] r8152: split RTL_VER_17 into QFN68 and
 QFN100 package variants
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:26 +0000
Message-ID: <179706560670.3148.9671839819290343654@kernel.org>
In-Reply-To: <20261208072343.2411-9-nic_swsd@realtek.com>
References: <20261208072343.2411-9-nic_swsd@realtek.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] RTL8159 QFN100 parts silently switch to a new firmware file
  that has no fallback.
- [Medium] Backporting the previous commit without this one applies the
  QFN68 MAC firmware to QFN100 parts, and this commit has no Fixes: tag…

--

r8152: split RTL_VER_17 into QFN68 and QFN100 package variants

This splits RTL_VER_17 into RTL_VER_17_QFN68 and RTL_VER_17_QFN100. The
package is detected from the PLA_PKG_DET register in __rtl_get_hw_ver().
QFN100 is now given a separate firmware image (rtl8159-2.fw), and a
QFN68-only u2phy backup-restore write is added in r8157_init().

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 3e16d0f832bc3..103d8430da424 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -10172,6 +10200,7 @@ static int rtl_ops_init(struct r8152 *tp)
>  #define FIRMWARE_8156B_2	"rtl_nic/rtl8156b-2.fw"
>  #define FIRMWARE_8157_1		"rtl_nic/rtl8157-1.fw"
>  #define FIRMWARE_8159_1		"rtl_nic/rtl8159-1.fw"
> +#define FIRMWARE_8159_2		"rtl_nic/rtl8159-2.fw"

[ ... ]

> @@ -10223,9 +10253,12 @@ static int rtl_fw_init(struct r8152 *tp)
>  	case RTL_VER_16:
>  		rtl_fw->fw_name		= FIRMWARE_8157_1;
>  		break;
> -	case RTL_VER_17:
> +	case RTL_VER_17_QFN68:
>  		rtl_fw->fw_name		= FIRMWARE_8159_1;
>  		break;
> +	case RTL_VER_17_QFN100:
> +		rtl_fw->fw_name		= FIRMWARE_8159_2;
> +		break;

[Severity: Medium]

Before this patch, every 0x2020 chip was RTL_VER_17, and rtl_fw_init()
requested rtl_nic/rtl8159-1.fw for all of them. QFN100 parts now request
only rtl_nic/rtl8159-2.fw. Nothing falls back to the old file.

If rtl8159-2.fw is not installed, rtl8152_request_firmware() only logs a
warning:

drivers/net/usb/r8152.c:rtl8152_request_firmware() {
    ...
    rc = request_firmware(&rtl_fw->fw, rtl_fw->fw_name, &tp->intf->dev);
    ...
    if (rc) {
        rtl_fw->fw = ERR_PTR(rc);
        dev_warn(... "unable to load firmware patch %s (%ld)\n" ...);
    ...
}

rtl8152_apply_firmware() then returns early on IS_ERR_OR_NULL and no
patch is applied.

Commit a51e171e176c ("r8152: Add firmware upload capability for
RTL8157/RTL8159") says the RTL8159 "requires firmware for its PHY in
order to work at connection speeds > 5GBit".

Take a QFN100 system with only rtl8159-1.fw installed. Could it lose the
PHY patch, and with it >5G operation, after a kernel upgrade? That
assumes rtl8159-1.fw was actually being applied on QFN100 with the older
kernel.

Is rtl8159-2.fw already in linux-firmware? The commit message only says
"QFN100 uses a different firmware image from QFN68, so rtl_fw_init()
selects rtl8159-2.fw for it". Could it also say that QFN100 users stop
receiving rtl8159-1.fw, where the new file comes from, and what happens
when it is missing?

[ ... ]

> @@ -10318,7 +10382,20 @@ static u8 __rtl_get_hw_ver(struct usb_device *udev)
>  		version = RTL_VER_16;
>  		break;
>  	case 0x2020:
> -		version = RTL_VER_17;
> +		ret = __rtl_get_pkg_det(udev, &pkg_det);
> +		if (ret < 0) {
> +			version = RTL_VER_UNKNOWN;
> +			dev_err(&udev->dev, "Failed to read package: %d\n",
> +				ret);
> +		} else if (pkg_det == 0x1e || pkg_det == 0x1c) {
> +			version = RTL_VER_17_QFN68;
> +		} else if (pkg_det == 0x18 || pkg_det == 0x1a) {
> +			version = RTL_VER_17_QFN100;

[Severity: Medium]

Does this patch need a Fixes: tag, or a note that the previous patch in
the series depends on it?

The previous patch, "r8152: accept PLA and USB firmware blocks for
RTL8157 and RTL8159", adds RTL_VER_16/RTL_VER_17 to
rtl8152_is_fw_mac_ok(). It carries "Fixes: a51e171e176c", so it is a
stable candidate.

Before that patch, any RTL_FW_PLA or RTL_FW_USB block for RTL_VER_17
failed rtl8152_is_fw_mac_ok(). rtl8152_check_firmware() then rejected the
whole image ("check PLA/USB firmware failed").

Suppose only the previous patch is applied, on a stable tree or when
bisecting between the two patches. Every RTL8159, QFN100 included, is
still RTL_VER_17 and still requests rtl8159-1.fw:

__rtl_get_hw_ver()
    case 0x2020:
        version = RTL_VER_17;

rtl_fw_init()
    case RTL_VER_17:
        rtl_fw->fw_name = FIRMWARE_8159_1;

The PLA/USB MAC patches in that image are now accepted. They are written
to QFN100 hardware through rtl8152_apply_firmware()->
rtl8152_fw_mac_apply().

This commit message says that image is the QFN68 one ("QFN100 uses a
different firmware image from QFN68"). It also says guessing the package
"could apply them to a part that does not support them".

If the QFN68 PLA/USB blocks in rtl8159-1.fw are harmful on QFN100, should
this patch carry Fixes: a51e171e176c so it is backported together with
the previous one? If they are harmless, does the commit message overstate
the reason for the split?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
