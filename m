Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960623;
	b=2hEDVFJWwwOOJWqdviqV+h46hT9CURLBcr279k6h4hUdVrG85Rz3J911KyASFRC5g8Y3
	 M/N515J84/F3JJdG9lsQT1i5UZx+pwxu0fBucW0RXaQaeBxNlmCt5yoy9VMixbVgsSy6o
	 wjsbErzovuyCLrYhfT2V3noPYzzt0R/1+x6yWum4jB1jqDzIVFtW+cFplkQuLEGMifXbr
	 CylJbgM937YMr7lgLZLo9Oe0cJBrcH7XN880VbmF8XbWDyjXHm3W5iCCm58zxok6G9ZOI
	 Yd334J9uzeHF//OGQrIw7eY0E83eG7d3FGLXylpnY/S3OHZF7vshPG77NadRNXjzT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960623;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=R/2LtupVrHeCop1/5SSAcITlxosx3HBnP8G2/1YpQmU=;
	b=Q7+EFOV2RSzRLWQlDRLTPq+QVn1LKojxtxPA5+TBsw6gYHVLIlmRsl8Afu6cj+KcWK5/
	 mLIa6CoU9qzTB4rmnAxzyBrr0WvuC2MNUTKLUPR0FcXCuDJQWJxK2MffJEUO1vl+b4+y7
	 5bDQC7ZOhTG7JkKW8vSgSutvGhBUl6/2NJ5aCRJGicL6O0RN/WT7gcoDHjntjnVJCgxv3
	 /Pbm057YpJ8QlU3293ldMOknFabIrTEp4neMlviKGAIkskpxsFAJguDoQhfAMwp0maMXe
	 fU55T38rbH3tjCyShnGyOSL5OFBl1TCpAmE3U1nyvxDWF83oTCqgAdvchtnMaUMjpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9lo.re;
	spf=pass smtp.mailfrom=9lo.re;
	dkim=pass header.d=9lo.re header.i=@9lo.re header.a=rsa-sha256 header.s=protonmail3 header.b=GudlsuDW;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC013606A334;
	Tue, 22 Dec 2026 17:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC013606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9lo.re
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9lo.re
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9lo.re header.i=@9lo.re header.a=rsa-sha256 header.s=protonmail3 header.b=GudlsuDW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=9lo.re;
	s=protonmail3; t=1797960618; x=1798219818;
	bh=R/2LtupVrHeCop1/5SSAcITlxosx3HBnP8G2/1YpQmU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=GudlsuDWSPEyy4X8sXuX+d8iQyeJH6+hsqhPCbO7PaRVdvZ3ZTY6w44+jRcVSk2bR
	 rJlkKOrMl5eJjUlspD+wUkzaT0jPKBRkrXOucWizHIPW/t8TSx6zoE6SJy8lTn1RLC
	 wcgRytHM0mJ4JY7rnG4LbGTsUZurMhM3lw/SjLek/CQ8bGMc7H2E08vAM2tZ7K2idu
	 BRWyyZaFmT5yTQso8+M4Z3jY4Gh6vUobu9b55Kg3oZLT7zbyfNUwVh7CUt3lrvJ8G+
	 FUnDdHq6VdaMw0j2S5jlbLmG8qPc4FDcpbk+pBYngNFpt9MoCKkhnxuN5fp+YPvkOU
	 eq3tPJYvODsJw==
Date: Tue, 22 Dec 2026 17:30:12 +0000
To: "oliver@neukum.org" <oliver@neukum.org>
From: Ingo Reitz <ir@9lo.re>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
Subject: [PATCH] net: usb: cdc_ether: receive frames after a MAC address change
Message-ID: <9Vog-gFoiyCRb-6dbxUABthcv6ntBDtKDcSCOd2RQ0moU1pPysK6rgyTZKWrSIWD-i6VAhYGbJJeR6RsOrbhq7KTe3QJ2K-TCp9jF5wTXI4=@9lo.re>
Feedback-ID: 102649434:user:proton
X-Pm-Message-ID: 6bc66ce146b8d19200d4eaf489712683d7e0b323
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------31f58ef45b29feaa665f33b9b3db6bea645f1d0fffa0c46c4520dfd5ac5032b6"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------31f58ef45b29feaa665f33b9b3db6bea645f1d0fffa0c46c4520dfd5ac5032b6
Content-Type: multipart/mixed;boundary=---------------------5f98a1aed20b7635e8b72935d67e337f

-----------------------5f98a1aed20b7635e8b72935d67e337f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

cdc_ether and cdc_ncm use eth_mac_addr() to change the MAC address, which
only updates the netdev. The device is not told, so its directed packet
filter keeps matching the permanent address and it drops unicast frames
sent to the new one. The link is up and transmit works, but DHCP fails
when the server replies with unicast.

This was seen with an ASIX AX88179B (0b95:1790) bound to cdc_ncm on an
arm64 system, using a MAC address different from the permanent one.
Setting the interface to promiscuous mode by hand made it work.

Request promiscuous mode from the device in usbnet_cdc_update_filter()
while a user-set address differs from the permanent one.

Fixes: c472ab68ad67 ("cdc-ether: clean packet filter upon probe")
Fixes: e10dcb1b6ba7 ("net: cdc_ncm: hook into set_rx_mode to admit multica=
st traffic")
Cc: stable@vger.kernel.org
Signed-off-by: Ingo Reitz <9l@9lo.re>
---
 drivers/net/usb/cdc_ether.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/usb/cdc_ether.c b/drivers/net/usb/cdc_ether.c
index b5e4b195b69a..ce75f1ec3c73 100644
--- a/drivers/net/usb/cdc_ether.c
+++ b/drivers/net/usb/cdc_ether.c
@@ -70,11 +70,14 @@ void usbnet_cdc_update_filter(struct usbnet *dev)
        u16 cdc_filter =3D USB_CDC_PACKET_TYPE_DIRECTED
                        | USB_CDC_PACKET_TYPE_BROADCAST;

+       bool mac_changed =3D net->addr_assign_type =3D=3D NET_ADDR_SET &&
+                          !ether_addr_equal(net->dev_addr, net->perm_addr=
);
+
        /* filtering on the device is an optional feature and not worth
         * the hassle so we just roughly care about snooping and if any
         * multicast is requested, we take every multicast
         */
-       if (net->flags & IFF_PROMISC)
+       if ((net->flags & IFF_PROMISC) || mac_changed)
                cdc_filter |=3D USB_CDC_PACKET_TYPE_PROMISCUOUS;
        if (!netdev_mc_empty(net) || (net->flags & IFF_ALLMULTI))
                cdc_filter |=3D USB_CDC_PACKET_TYPE_ALL_MULTICAST;
--
2.56.1
-----------------------5f98a1aed20b7635e8b72935d67e337f--

--------31f58ef45b29feaa665f33b9b3db6bea645f1d0fffa0c46c4520dfd5ac5032b6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0Fgmsqs5QJEGs+7tXsQNkyRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmcRPYWDmEFeAKbHXVMPJTO3JHZRj7NFzXrIrQbA
UA9C8xYhBMv0DY/EV21SJD+Wjms+7tXsQNkyAADcjgEAmvpaKtdS5/GbNwa5
HCrFpH7k50JMBJ/ULb4+ojdzcyoBAP0Ojf6Fqnb3xuhgmn/YBsK23S/a+3jp
Dus4p8EEwKwD
=bvL1
-----END PGP SIGNATURE-----


--------31f58ef45b29feaa665f33b9b3db6bea645f1d0fffa0c46c4520dfd5ac5032b6--

