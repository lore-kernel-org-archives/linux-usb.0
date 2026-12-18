Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.242.233.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637425;
	b=0cj8Hvq79vrPXaD3uv1devothL+amzNuK8f0yNOS2IFq14eioEIK+QuF4B909psO8xwC
	 r8ZjMKeBgc/a+ymS1wv0MnRsjoIHEGU/6B2eNM6ef+UhoVckxuzygdf9l5VHoUUWSrM7A
	 oxm5F1nBW27ywQGQyWWOTZD7LkQpNPiceSgnf3eKbt2jr0OHhPI9y5oPGn1tdkhKwLvN8
	 YVbg0k0cVH7FToUB5t61GG2cpr00YAiowdIQrd0BDek66g5UpxCRrYcEXUSg1jyjDk2q+
	 s9QhSBfIRBpEM2YWLfm8frdWa8EsaE/c/cyIHNsyDHB8JS8sqlJewu8k9zFE1szg80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CLIENT-IP:X-CLIENT-HOSTNAME:X-VADE-SPAMSTATE:X-VADE-SPAMCAUSE:
	 X-DCC--Metrics:X-purgate-type:X-purgate-Ad:X-purgate:X-purgate:
	 X-purgate-size:X-purgate-ID;
	bh=KQm8ra0FYQxNDvsTZze0QS4GShQithXDmcR31N5x9ks=;
	b=rnO/Wz/z3lmfm0vp/8l0HSwOSHm4jBDXfCyjOCDQEwkKUSDcLUcECQzVqffc5XW+n+0I
	 GKkavdAI8m5slYglfr/N3zxAwX7Utv2N+N4YX5ianj3/w44hyfmkE3PNqFG5/SSP/H1GB
	 hUqOAdegjIZlFHBejdvBHSYJt7pki+yfx4Q27mTUy7PbbA9sWkcNyMEAo5Zwxn6oBBR3t
	 2CW074JTtW4mHqUX2ihKom9TDwFyl6T4bkHL3y17J4l4eXy8JVMEURC+4iIqpv7Y8uLsH
	 YmqTOfj9Z7vNIUaNErGXnxW5HNTM9P+vP5tEBe5HNCD9HmxSHijtwdDIRmljOlVnu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vanilla.pl;
	spf=pass smtp.mailfrom=vanilla.pl;
	dkim=pass header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=KdcHEaWD;
	arc=none smtp.remote-ip=46.242.233.76
Received: from cloudserver3328023-3328054.online.pro (cloudserver3328023-3328054.online.pro [46.242.233.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B0606A32D;
	Fri, 18 Dec 2026 23:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=KdcHEaWD
Received: from op-sv042.home.net.pl (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.mx (Postfix) with ESMTPS id 8562E260F12;
	Sat, 19 Dec 2026 00:43:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=vanilla.pl; s=dkim;
	t=1797637416; bh=DrxIlSe5hlHrUY8nQNVm2QaAdKZ0YcibOk1/xYNlr64=;
	h=From:To:Cc:Subject:Date;
	b=KdcHEaWD1jrQovTDI6mgEm+qeZZOtZRUGgjUHby1GlXJ9j+z+nnXjG+0EjnjmNUcs
	 0F3pbpWmQci8k5FWiLZE+8/Z5ivxlXNIV/BuLG/oH+TWXs+iXnl1HFsA4EJR4BFOab
	 7ScmxUKZfBdO1fmyilfEq9Rh7cYlNSTQZK4GRZPRCD0jk3BK9r4eBlA9BUZQurwOsY
	 ajEkOMP8/oNk8ODIXM8fI06gG6q0uBp/XJty5297Blep46paLjUu9qHLHkxvr3Ipbr
	 iTTTiw+8Qi2x1THMFxR6Oj4LHCjFFNR72AyaHczv8T7qUvvsWYcI2pns5zCecN65t3
	 N1w48cwKlv0sw==
Received: from pandora.vanilla.pl (77-236-26-111.static.play.pl [77.236.26.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by cloudserver3328023-3328054.online.pro (Postfix) with ESMTPSA id 838B1260CF5;
	Sat, 19 Dec 2026 00:43:35 +0100 (CET)
From: Marek Figielski <marek@vanilla.pl>
To: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Marek Figielski <marek@vanilla.pl>
Subject: [PATCH net] net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm ID
Date: Sat, 19 Dec 2026 00:43:26 +0100
Message-ID: <20261218234326.2473304-1-marek@vanilla.pl>
X-Mailer: git-send-email 2.53.0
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
X-CLIENT-IP: 77.236.26.111
X-CLIENT-HOSTNAME: 77-236-26-111.static.play.pl
X-VADE-SPAMSTATE: clean
X-VADE-SPAMCAUSE: dmFkZTGEIHvU9hSMe1oGZvpR+th9rIllWk4dtih+EGwYN3bt0UUOHKEMo/oKRkzgthhk6CWD47aydgI4z5okKz/MFe3mQmk/bDFuip0yWHTZ7H1qHWwVJP9tnVAUEe7scEgXRmAtRc9L9S6/koQA1v9S+9rCKgqVDWqaIxYB3JOQ89DvatAtbONPRHp+uALl0tja/ErZlFehtDBXLYDtJUfuQwQHt/kEnXTuqa2OLhvUgiJ9kQkA+t2JNWzmkt6ZnUGtDmn/wyUHE468Qi1EZDUnUiFhyNLL+b5QwK4W8SUigtt/xnDWKKhRJR26J61sXe560BSzYDddMrItzXSUxQYegUIWCTPSxifDqG8WD5VS/+1hRM9sCLwEs/i9WZQ4XmuN3NTa4Hc/OoRxfCHQU/Z+jlNNiIGY80+jMGVdoSeJ1Yw/DqrP5ZF0wCzf8ok5pJ8lENQkpfNtE07hDPlNfxDfhGjSqFGXZbBFpGtmcZrsqODS2GSxe+TKVO2nVAhfLzTYBWcvxEVojer1w8mEINi3NyGOqi4cqmxJQT4dnLsfWj30YiEThRnSQDG8LSkObmO3uxo19G+Qhi0dZJMkDmO6me0ynieg2YYx8eBoB5x4eT4V+zVisIU0XrwKC3a0Aoe9ttNZtreRZAdlwblkOGulosd3ERQ0vUr3lTCsQj4P7fdORA
X-DCC--Metrics: op-sv042.home.net.pl 1024; Body=10 Fuz1=10 Fuz2=10
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 2889
X-purgate-ID: 152494::1797637416-D7FFE236-D8F95FD8/0/0

Add the ASKEY WWHC050 (Qualcomm MDM9635) LTE module as built into the
ASUS 4G-AC53U router. This variant enumerates with the generic Qualcomm
0x9026 product ID instead of the ASKEY 1690:7588 ID that is already
supported, using this composition:

DIAG + ADB + MODEM + MODEM + RMNET

The RMNET interface needs DTR set. Without it the data call connects
and ARP and DHCP towards the module work, but no traffic is forwarded
to or from the network.

The existing QMI_FIXED_INTF(0x05c6, 0x9026, 3) entry belongs to another
composition using this product ID. It does not match this module, where
interface 3 is a CDC data interface.

T:  Bus=01 Lev=01 Prnt=01 Port=00 Cnt=01 Dev#=  2 Spd=480  MxCh= 0
D:  Ver= 2.10 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1
P:  Vendor=05c6 ProdID=9026 Rev=ff.ff
S:  Manufacturer=Android
S:  Product=Android
S:  SerialNumber=xxxxxxxxxxxx
C:* #Ifs= 7 Cfg#= 1 Atr=80 MxPwr=500mA
A:  FirstIf#= 2 IfCount= 2 Cls=02(comm.) Sub=02 Prot=01
A:  FirstIf#= 4 IfCount= 2 Cls=02(comm.) Sub=02 Prot=01
I:* If#= 0 Alt= 0 #EPs= 2 Cls=ff(vend.) Sub=ff Prot=ff Driver=(none)
E:  Ad=81(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=01(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:* If#= 1 Alt= 0 #EPs= 2 Cls=ff(vend.) Sub=42 Prot=01 Driver=(none)
E:  Ad=02(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:* If#= 2 Alt= 0 #EPs= 1 Cls=02(comm.) Sub=02 Prot=01 Driver=cdc_acm
E:  Ad=84(I) Atr=03(Int.) MxPS=  10 Ivl=32ms
I:* If#= 3 Alt= 0 #EPs= 2 Cls=0a(data ) Sub=00 Prot=00 Driver=cdc_acm
E:  Ad=83(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=03(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:* If#= 4 Alt= 0 #EPs= 1 Cls=02(comm.) Sub=02 Prot=01 Driver=cdc_acm
E:  Ad=86(I) Atr=03(Int.) MxPS=  10 Ivl=32ms
I:* If#= 5 Alt= 0 #EPs= 2 Cls=0a(data ) Sub=00 Prot=00 Driver=cdc_acm
E:  Ad=85(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=04(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:* If#= 6 Alt= 0 #EPs= 3 Cls=ff(vend.) Sub=ff Prot=ff Driver=qmi_wwan
E:  Ad=88(I) Atr=03(Int.) MxPS=   8 Ivl=32ms
E:  Ad=87(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=05(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms

Signed-off-by: Marek Figielski <marek@vanilla.pl>
---
 drivers/net/usb/qmi_wwan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/usb/qmi_wwan.c b/drivers/net/usb/qmi_wwan.c
index e9873dc1d..ee7924d15 100644
--- a/drivers/net/usb/qmi_wwan.c
+++ b/drivers/net/usb/qmi_wwan.c
@@ -1126,6 +1126,7 @@ static const struct usb_device_id products[] = {
 	{QMI_FIXED_INTF(0x05c6, 0x9022, 2)},
 	{QMI_QUIRK_SET_DTR(0x05c6, 0x9025, 4)},	/* Alcatel-sbell ASB TL131 TDD LTE (China Mobile) */
 	{QMI_FIXED_INTF(0x05c6, 0x9026, 3)},
+	{QMI_QUIRK_SET_DTR(0x05c6, 0x9026, 6)},	/* ASKEY WWHC050 (Qualcomm ID) */
 	{QMI_FIXED_INTF(0x05c6, 0x902e, 5)},
 	{QMI_FIXED_INTF(0x05c6, 0x9031, 5)},
 	{QMI_FIXED_INTF(0x05c6, 0x9032, 4)},
-- 
2.53.0

