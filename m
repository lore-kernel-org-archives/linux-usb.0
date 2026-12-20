Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728079;
	b=GOZskXdVAIBebBq22kuEQtVgbEVgXxTIT/8Zurwue+RGYlpY06mOJ65/S/RRWMfhujJx
	 mLAaMpVcTx5UfwKa6h+arwz3kXL2w2GQisghfrmZtGeEanhN4ttHTuavFFje5E8avZgM1
	 gtSNp42CRHMziAdK8mqLTEtSVIc2oEuYB4lswgkYMkQn1eckJvoNrV5toXhusgtN/QpIf
	 r61wsdUc90rDT2fk6OgIKL90u6WTSmZiwqRRGWN99cIlr3NFDtjE2ZvQBvMnbL8YNq9FX
	 kkz4VISO013YNm78EIwBa6aBC8AndDXpd9FMx+Q9sSyXMRqSJSI2L394VNv/HShM+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BMLvKEsrlqc6kQHCWujtbE451JgFy8CpP6d9/YxfI3U=;
	b=umJGWjDJE+lCVzlKrqR1eXCMOqzvG0fKz3YByO9Cs/G9EUp6zeauWt2lJ1Ru49Vpa1CD
	 EcLl3eGWYSJlJ6wzf7YLU6/D6bRzPK/Hn9fB3sBIilc2ejBll5OP051I+aNQq/lELt512
	 gaWB4eWKpVUax3u6kvn2KpaSgOmaMEcHpPf6i7vNc5KlRROw09XdoovJoLM5+LB8fBELu
	 MxrX9ftz8+gvJJhn3RMnus8Smpd2P/c9F0nV1E6gD1xC/n4E4nl0O14bzv0XSiFdIcmtb
	 1gRl/kgbliquwowrk3SdLlrMnkQhGUC7CS5ZkdgpJX8ey+2FFfh//oBMjLl68u1HAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkFNd6qF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2491606A6B0;
	Sun, 20 Dec 2026 00:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkFNd6qF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11ED41F000DD;
	Sun, 20 Dec 2026 00:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728079;
	bh=BMLvKEsrlqc6kQHCWujtbE451JgFy8CpP6d9/YxfI3U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lkFNd6qFYfxdCp44md+7WsugotyPdM6zvtKptlOkeru6lOaEi74GVLzFEitfQ4NVT
	 Wisw/sOB2aUjfo6IeywzL18s7a4tol2S5wcT/90FZ/9wDxlQEMdPz3mOpz9zTDSTs2
	 oPCtv3vd793LPnmGVavg0/V2d3qTbl2T6Pl6EGNM0ur7M3b9isbYoidqmBDMxGtpRq
	 BnwUYwCD6oPQgsQTG20jGHkpBxlz6RnRBkOedPL6hU2eVYy5PKy6QfPiWDJ4GqYQ0C
	 33vcohvLfThMhw4dIrMLAaGO6LXTtOQo/A3uclEQoJ6TEVv5edCZibWjTqxIzGQVyY
	 9mrOT+3g2dZog==
Subject: Re: [PATCH net-next v12 08/12] r8152: split RTL_VER_17 into QFN68 and
 QFN100 package variants
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:38 +0000
Message-ID: <179772807865.3147.2371231296667510738@kernel.org>
In-Reply-To: <20261218053749.45769-9-nic_swsd@realtek.com>
References: <20261218053749.45769-9-nic_swsd@realtek.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The series order opens a firmware hazard one patch before
  closing it, by the author's own account.

--

r8152: split RTL_VER_17 into QFN68 and QFN100 package variants

This patch splits RTL_VER_17 into RTL_VER_17_QFN68 and RTL_VER_17_QFN100.
The package is detected by a new PLA_PKG_DET register read in
__rtl_get_hw_ver(). It also updates every RTL_VER_17 case in the driver,
adds a QFN68-only u2phy backup restore write to r8157_init(), and makes
rtl_fw_init() select rtl8159-2.fw for QFN100.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 4da26472af9ac..d5a86c8a9a335 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -4906,7 +4920,8 @@ static bool rtl8152_is_fw_mac_ok(struct r8152 *tp, struct fw_mac *mac)
>  			break;
>  		case RTL_VER_14:
>  		case RTL_VER_16:
> -		case RTL_VER_17:
> +		case RTL_VER_17_QFN68:
> +		case RTL_VER_17_QFN100:
>  			fw_reg = 0xf800;
>  			bp_ba_addr = PLA_BP_BA;
>  			bp_en_addr = USB_BP2_EN;

[ ... ]

> @@ -10226,9 +10256,12 @@ static int rtl_fw_init(struct r8152 *tp)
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
>  	default:
>  		break;
>  	}

[Severity: Medium]
Does the order of the series leave a window where an RTL8159 QFN100 applies
the PLA/USB blocks from the QFN68 image?

The previous patch, b0103af8d0eb ("r8152: accept PLA and USB firmware blocks
for RTL8157 and RTL8159"), adds case RTL_VER_17 to both the RTL_FW_PLA and
RTL_FW_USB branches of rtl8152_is_fw_mac_ok(). At that commit every 0x2020
chip is still RTL_VER_17, and rtl_fw_init() still picks FIRMWARE_8159_1 for
all of them.

At that commit, a QFN100 part would go through:

  rtl_fw_init()              -> FIRMWARE_8159_1
  rtl8152_check_firmware()   -> PLA/USB blocks now accepted
  rtl8152_apply_firmware()   -> rtl8152_fw_mac_apply()

Before that patch, these blocks reached the default case in
rtl8152_is_fw_mac_ok(). rtl8152_check_firmware() then rejected the whole
image with "check PLA firmware failed" or "check USB firmware failed". So
QFN100 never had these blocks applied.

This commit message describes that image this way:

  "That image is the QFN68 one, and it is not known whether its PLA/USB
  blocks, which the previous patch now accepts, are safe on QFN100."

Both patches carry Fixes: a51e171e176c. This patch, though, depends on
r8157_init(), which comes from "r8152: split r8156_init by generation and
factor out wait_autoload_done" and "r8152: add new init writes for
RTL8156/8156B/8157/8159". Neither of those has a Fixes tag.

A stable backport that takes only the previous patch, or a bisect that
stops on it, would land in the state the commit message calls of unknown
safety.

Could the package split be moved before the PLA/USB acceptance? Or could the
new RTL_VER_17 cases in the previous patch be limited to QFN68? The final
mainline state does not have this problem, because this patch moves QFN100
to rtl8159-2.fw.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
