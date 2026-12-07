Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625172;
	b=WRVv5moSUmbnsq2ZBu+FdxN7TaJ/QM9ldPU+iD0zFJlkdr9aZIcsaDUm8aYjWn17ozp9
	 ushuBNVkRGTsNNvtDznIJbE2ifz5aa3bw7Tfzexm82Ca012zS1eRnBNa0QaWgpyRxZOno
	 LNT7ez0muRE31Gt0DalwkTdn00hSTXyfNN6N4mhfxTl8QALNXqtEQXOeMpoSmXHCGJq6e
	 KlAxUiVfpQ36OCtqIXyz/1Lqp3KC+x8dMU3vj0JXvnLwrMyzDqwglF3yToKV0ZA1EKrVW
	 UxVdy82toof3m3PARGURplMxmciX+4+TxLpUeLu+0pknC8d6O6/6hnPz25JySH48C6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=194BB7LdTuwHDj14XIviKcFCgiygWq8QGVAOXHUzUXw=;
	b=g9ZEH2jd39pBxmTPvPK6SDO0cyexixz5A6TUU4PjBiZybdE8t4u6WjL3x2YTfzmKVWb5
	 5VxskXVilF4LkT1/lQe/LREv8WaOqOiliKPFfBW3WodfyaUCk+nlVAR/9iYSam7IeQLZo
	 k/Ry5FghjgMPdt6RySWHJWHFeQjdAgv4IdaJHuX2+Pk2X3TXaF4fPF/IQNrcPmgSH/Zm4
	 5+DQQX+GoDG6/KVWNsLqPrI3ynXqZsb4vSBVZbUM2nkn3UL/Igcu2+rN81ljBBcisFOP0
	 4wjc4jAhg17u74rd95ibS/4ZpDRKwhlh6VHjUr/zRQubepnp1kbp/6P7a4nHokE5O6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av1n3Ay+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F07B606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av1n3Ay+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FBB61F00936;
	Mon,  7 Dec 2026 06:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625172;
	bh=194BB7LdTuwHDj14XIviKcFCgiygWq8QGVAOXHUzUXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=av1n3Ay+wnPbvT2qSIOZ6BN0zZ9MzIaTDR54y996AOfzVxTOKpam2UeDir045aSG4
	 +jmlrm8VhEHrKmHjk+FF7B3AydUNmgOgIdxP6X51bf1vUWSgEjPRSyI48JqtHpFS/z
	 vzdIZigC61xYlmVvoRDzpk2vXjHDYQOU7HP/bq0tiWabHM9nKK9g84HY25MRT+qUad
	 PsepUdc3UN9uc4It5pQdVTw5+9Wc8Y+ZQLTPUt2LCRBziYco4eBwxjV3BAX2lp+U7U
	 HCmKXobcg12MJ5HLh7aogVDbP61lJtoItXhXD/Cbaa/ka0Tz9PCkglqwAarN+TmbYR
	 c6eIc3q7xjPAQ==
Message-ID: <sashiko-outbox-253406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 1/3] net: usb: ax88179: Add PTP data
 structures and definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206-ptp-v2-1-2b0785e3c0e1@birger-koblitz.de>
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
 <20261206-ptp-v2-1-2b0785e3c0e1@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:32:51 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: usb: ax88179: missing 4-byte LE swap in
  ax88179_write_cmd()
- [Low] net: usb: ax88179: commit message omits changes and overstates
  struct addition
--

commit 617e217b93c1ebb52fd720e5789e93422f4ae6f0
Author: Birger Koblitz <mail@birger-koblitz.de>

> net: usb: ax88179: Add PTP data structures and definitions
>
> Add a PTP data structure to ax88179_data. Define the registers for
> enabling PTP and verifying support for PTP on the chip.
>
> The registers relevant for PTP on the chips have a width
> of 32bits. They are transferred over USB as Litte Endian.
> Add ax88179_write_u32() for the register writes.
>
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>

[Severity: Low]
Does the commit message accurately reflect all the changes in this patch?

It says a PTP data structure is added to ax88179_data, whereas the patch
only adds a forward declaration for struct ax88179a_ptp and a ptp pointer.

It also omits the size =3D=3D 4 conversion added to ax88179_write_cmd_async=
()
and the RX descriptor flags AX179A_RX_PD_HDR_CRC_ERR and AX179A_RX_PD_PTP.
The formatting change to AX_RX_BULKIN_QCTRL in ax88179_lib.h also looks
unrelated to PTP.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..5f2b76010e30c 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -70,14 +70,20 @@ static int __ax88179_write_cmd(struct usbnet *dev, u8=
 cmd, u16 value,
>  void ax88179_write_cmd_async(struct usbnet *dev, u8 cmd, u16 value,
>  			     u16 index, u16 size, void *data)
>  {
> -	u16 buf;
> -
>  	if (size =3D=3D 2) {
> -		buf =3D *((u16 *)data);
> +		u16 buf =3D *((u16 *)data);
> +
>  		cpu_to_le16s(&buf);
>  		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
>  				       USB_RECIP_DEVICE, value, index, &buf,
>  				       size);
> +	} else if (size =3D=3D 4) {
> +		u32 buf =3D *((u32 *)data);
> +
> +		cpu_to_le32s(&buf);
> +		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
> +				       USB_RECIP_DEVICE, value, index, &buf,
> +				       size);
>  	} else {
>  		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
>  				       USB_RECIP_DEVICE, value, index, data,
> @@ -129,6 +135,14 @@ int ax88179_write_cmd(struct usbnet *dev, u8 cmd, u1=
6 value, u16 index,
>  	return ret;
>  }
> =20
> +int ax88179_write_u32(struct usbnet *dev, u8 cmd, u16 value, u16 index, =
u32 data)
> +{
> +	u32 buf =3D data;
> +
> +	cpu_to_le32s(&buf);
> +	return __ax88179_write_cmd(dev, cmd, value, index, 4, &buf);
> +}

[Severity: Medium]
Should ax88179_write_cmd() also byte-swap size =3D=3D 4 writes?

ax88179_read_cmd() converts both 2-byte and 4-byte reads from little-endian
to host byte order, and this patch adds a size =3D=3D 4 cpu_to_le32s() bran=
ch
to ax88179_write_cmd_async().  However, ax88179_write_cmd() still only
swaps size =3D=3D 2 and forwards 4-byte buffers unchanged.

In commit "net: usb: ax88179: Add PTP Implementation",
ax88179a_ptp_pps_ctrl() reads 4 bytes with ax88179_read_cmd(), updates the
PPS bit in host order, and writes it back with ax88179_write_cmd().

On big-endian hosts with PTP enabled, this writes a byte-swapped value back
to hardware and corrupts PBUS register 0x000F:0x1894 (ax88279_ptp_pps_ctrl()
and ax88179a_ptp_config() hit the same mismatch).

Adding a size =3D=3D 4 cpu_to_le32s() branch to ax88179_write_cmd() or
switching those callers to ax88179_write_u32() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-ptp-v2-0-2=
b0785e3c0e1@birger-koblitz.de?part=3D1
