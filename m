Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750732;
	b=FPirRgkSzkhVOy4H2ClGHcPSS1lkANtPZ2vZDeWRqSN+wl6R49s9bZZ2L7sqMm1d5WBB
	 PH1R0wSqsS4obCtuz4KyXx8VNi2JnwwS6v8T1A81M1+TDZROClHYcvkEH2Bv6RnnMZ+Do
	 dhqPmhvjpo2ldcB5+KK7RW7uLUfu4Sq5CegtL2sci6d4Bm2d5TRGZdRBrjDoijD++Qn/V
	 L1ElLAyyABreiwjKYjXw09AtH/WCrg95+GKjF7xXV0suDjInVyZs4/BxfdebWgAf76dak
	 xMrvq9cDtAwjf0D26Bv5oiPmfal5Fe8m+uQR4/BbnLQfIpkR+XK33FK9Yiz8s4D0taQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=scXDSNCdDvs9qMEoZelRnZ/iy5T5BE+eah9gcOMmDXA=;
	b=UwkF77Wv5Jj5mEGKu2XeDllU01Z81qOVKiHiWJV79ty9WiaB4Tky9p/TvLlV+PwcQE79
	 TArf/hwkNF6DbfKgnt+kfIEAkLNgEMf37H4zGCQCWQTglBLx395ZLkJI/fNI63S0Rjfrm
	 m02HTUkrIPsm6SAFYjKbeHL3DnkUwGqjm4gYMZeQlk9RdRhS4/OX5O4xOy95HBfscQLGf
	 FvKrGTFXGrj1jIkYTd1jI/M6l/7kzB8ThpNVBH6KvNyxRCLj19tYKzJVuurL3CPVPwbqL
	 vkYteX6jdNV3jYzBJD8MzSBCaSAe957hKnsALt72hBEhfhWGXUOwOnlepyRxPB5c/RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5uHmOd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C861606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 17:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5uHmOd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B241F0092B;
	Tue,  8 Dec 2026 17:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750732;
	bh=scXDSNCdDvs9qMEoZelRnZ/iy5T5BE+eah9gcOMmDXA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M5uHmOd2nnTEQd5qC7aDGB7ZqBbxTUyapB+TAmQFqOSOitl1DiQl9Cok7CH719NfV
	 /W2oUzs5nkSCSdPi6ICdFVQd9BiQuak8VPN0+kFKWznRjnsc+6iErnryLmIQh/W7ii
	 +CMdFBEmfF+Bgv94x4rqblTXHI7gB/DMRpB2nXz8a/6lQeE0wYu1fkQbZhbGEWXLyj
	 F0YK43xM/0FXM0glTtG7u5Mc95xvcmum+EQ+VXKVhYkFqkHxiKCfXlPDPYI17T0Seh
	 q4TgRSigts0nJK1q9cLHtLXx19GJBu7Vg03eG9X4sVJUr7+xnQUz9GKrFOPCOrF08m
	 EicJm+a676ywg==
Message-ID: <sashiko-outbox-257164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-usb@vger.kernel.org
In-Reply-To: <20261208171242.443879-1-piyus@iiitd.ac.in>
References: <20261208171242.443879-1-piyus@iiitd.ac.in>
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
Date: Tue, 08 Dec 2026 17:25:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usbip: usbip_recv_xbuff() skips actual_length validation for
  OUT URBs
--

commit 8b40973dabcc48ff153050b290bc7646a5f6931f
Author: Piyus Kedia <piyus@iiitd.ac.in>

usbip: reject a negative actual_length in RET_SUBMIT

This commit adds a check in usbip_recv_xbuff() to reject negative
urb->actual_length values on the client side, failing the URB with -EPROTO
instead of returning early.

> diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_c=
ommon.c
> index 100f8920624bb..24597b374e04f 100644
> --- a/drivers/usb/usbip/usbip_common.c
> +++ b/drivers/usb/usbip/usbip_common.c
> @@ -847,6 +847,8 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct =
urb *urb)
>  			return 0;
> =20
>  		size =3D urb->actual_length;
> +		if (size < 0)
> +			goto error;
>  	}
> =20
>  	/* no need to recv xbuff */

[Severity: High]
Does the early return for usb_pipeout(urb->pipe) bypass actual_length
validation for all OUT URBs?

usbip_pack_ret_submit() copies rpdu->actual_length into urb->actual_length
for both IN and OUT URBs, so OUT URBs skip both the new size < 0 check and
the size > urb->transfer_buffer_length check and complete with status 0.

In drivers like sisusb_send_bulk_msg(), a negative actual_length moves the
buffer pointer before the allocation and increases the remaining length,
sending out-of-bounds slab memory on the next URB.

On the usbip_recv_iso() error path in vhci_recv_ret_submit(), urb->status is
also set to -EPROTO without clearing urb->actual_length to 0.

Validating urb->actual_length against [0, urb->transfer_buffer_length] befo=
re
the usb_pipeout() return (or in vhci_recv_ret_submit() after
usbip_pack_pdu()) would cover both directions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208171242.4438=
79-1-piyus@iiitd.ac.in?part=3D1
