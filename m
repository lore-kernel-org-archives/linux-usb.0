Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658729;
	b=PSVITditA3uEvvG060lNPEFVhVAbPtYL4MMz5IyLOrjiB6WzKbfZtwdsfC6h2bWRQvBi
	 8eqUrFK4DfbX2HRd1C/JP0FEyT7WT8kn8DAbpquQa4mJMl9Bzk5w3qKC6uZnHPX3q8vVv
	 tPcUIeq31UaSlalc4ZMgCr6XdOnt7wrFWl05fXQD9FBH9Ad7NPAvqhbLQcxiPuWhSJX77
	 WPn9J17NOkFjfml8VX15poroZfAS1bMSsmpfNs9Dj7QSXGGeCwnxAkECv/riNkUodV0qX
	 G2PDFITAo6QYSZjHX2K131uG4tiu2DfRsw4jIbUeAhL2IS1XIHTtzHslg7UT99S3JSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0OrUxt5KXytc9O/fBVHFpgPGygv/smM1qItQkqIzAcQ=;
	b=LlIv9kW/9L7pMrQ6pqGGpD4tY3hYoxe4SaGI6aNEVNAqn+bpMYkUGY1/RWRgiln5O/Pk
	 yU4AC5kAPzrRDrKJQZGBHCgQb4TsK6shRK2TkviFFRlp61LBh477dHwLeQ9paV1rmfkXh
	 vkBTz0SvcZNg9QOynOakxXOdBah5VLo4uCDC2EvkuuPsc02WjrXW2MTDxzKR/GNaquPyS
	 MThDsUA99r7FfFRx/4REKImuJLjGt40cB8P7YdQVPClRIyuEga9m0NAB1b376fRDkJFdz
	 5MZt3XIjBcnkWllj6DcZN3D7WWDOg510kXlJoBJ7ZhUj0Px853IuFTd8YVjdCqKbvNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFPhFOgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40B8606A339
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFPhFOgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC65E1F000D9;
	Sat, 19 Dec 2026 05:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658728;
	bh=0OrUxt5KXytc9O/fBVHFpgPGygv/smM1qItQkqIzAcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SFPhFOgIheGqGzxydP8aQqL6Cnj/AloN/wKH8s0NlaMzVcJHNXbze+ObXnvgTf9/Q
	 OxCt/3kF7UrHydFmPYQGMeUm7hwrmMttzFWeTIIZaeXPTtZQLOlL/A2k9Vdbje5Niz
	 0ou+vW3Fi98in0GG2ZFAJkfMJpK3DOSGd5y89TCw2KLOu/IaLjUZMIjWCNAT9aSSKS
	 jGU6aHPRBpUcms5PZ1VsGs14LdU9S4ZNkQTaGE8UNG3s4ChlQQHGPqRjUqVZb5iH8y
	 Lm3LzG3+En706L7Pkfd9dZ7lAVGj49eqs1ki2mpqVz6H+0jalQ0USfBBaCCGPoc2D4
	 xVG4RljbMr8CA==
Message-ID: <sashiko-outbox-279057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v12 11/12] r8152: add TGPHY register access for
 RTL8157 and RTL8159
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218053749.45769-12-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
 <20261218053749.45769-12-nic_swsd@realtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:38:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] r8152: uninit stack reads in wait_tgphy_cmd_ready() and
  r8157_phy_read()
- [Medium] r8152: wait_tgphy_cmd_ready() wedges NIC and leaks TX skbs
  without recovery
--

commit 92414415915dd1ef484ad0cbaff0c99d35298d0e
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: add TGPHY register access for RTL8157 and RTL8159

This commit routes PHY register accesses through per-chip rtl_ops.phy_read
and phy_write hooks and adds a TGPHY command channel implementation for
RTL8157 and RTL8159.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index c00168f7145af..20402ab8d4caf 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -1672,6 +1681,60 @@ static void ocp_reg_write(struct r8152 *tp, u16 ad=
dr, u16 data)
>  	ocp_write_word(tp, MCU_TYPE_PLA, ocp_index, data);
>  }
> =20
> +static int wait_tgphy_cmd_ready(struct r8152 *tp)
> +{
> +	u16 ocp_data;
> +	int ret;
> +
> +	ret =3D read_poll_timeout(ocp_read_word, ocp_data,
> +				test_bit(RTL8152_INACCESSIBLE, &tp->flags) ||
> +				!(ocp_data & TGPHY_CMD_BUSY),
> +				2000, 20000, false, tp,
> +				MCU_TYPE_USB, USB_TGPHY_CMD);
> +	if (ret) {
> +		rtl_set_inaccessible(tp);
> +		dev_err(&tp->intf->dev, "TGPHY cmd busy timed out\n");
> +		return ret;
> +	}

[Severity: Medium]
Can latching RTL8152_INACCESSIBLE here without recovery leak TX skbs on
tp->tx_queue?

Once RTL8152_INACCESSIBLE is set while the link is up, bottom_half() returns
early without draining tp->tx_queue or consuming tp->tx_free.  With
tp->tx_free non-empty, rtl8152_start_xmit() never calls netif_stop_queue(),
so TX skbs accumulate unboundedly and rtl8152_tx_timeout() never fires.

Unlike r8159_wait_backup_restore(), wait_tgphy_cmd_ready() runs during
active runtime.  During probe it also leaves PROBE_SHOULD_RETRY unset, so
rtl8152_probe_once() registers a dead netdev instead of retrying.  Matching
r8152_control_msg() (retry on probe, USB reset at runtime) would avoid both.

> +
> +	return test_bit(RTL8152_INACCESSIBLE, &tp->flags) ? -ENODEV : 0;
> +}
> +
> +static u16 r8157_phy_read(struct r8152 *tp, u16 addr)
> +{
> +	if (wait_tgphy_cmd_ready(tp))
> +		return 0xffff;
> +
> +	ocp_write_word(tp, MCU_TYPE_USB, USB_TGPHY_ADDR, addr);
> +	ocp_write_word(tp, MCU_TYPE_USB, USB_TGPHY_CMD, TGPHY_CMD_BUSY);
> +
> +	if (wait_tgphy_cmd_ready(tp))
> +		return 0xffff;
> +
> +	return ocp_read_word(tp, MCU_TYPE_USB, USB_TGPHY_DATA);
> +}

[Severity: Medium]
As reported by Jakub Kicinski on v7 [1], can ocp_read_word() here return two
uninitialized stack bytes instead of 0xffff?

ocp_read_word() leaves its local tmp uninitialized and ignores errors from
generic_ocp_read().  If RTL8152_INACCESSIBLE is set concurrently by
rtl8152_disconnect(), or if get_registers() returns -ENOMEM, tmp is never
written and callers like rtl8152_ioctl() copy those stack bytes to userspac=
e.

wait_tgphy_cmd_ready() hits the same issue because read_poll_timeout() calls
ocp_read_word() before checking RTL8152_INACCESSIBLE, reading uninitialized
stack memory on every subsequent TGPHY access and branching on an
uninitialized bit on -ENOMEM.

Initializing tmp to 0xffffffff in ocp_read_word() and checking
RTL8152_INACCESSIBLE before entering read_poll_timeout() would prevent both.

[1] https://lore.kernel.org/r/20261021005213.1255035-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218053749.4576=
9-1-nic_swsd@realtek.com?part=3D11
