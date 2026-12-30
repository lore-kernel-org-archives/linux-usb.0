Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.242.233.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591474;
	b=sjzZu7jAVYRDLBdWnTAy5rtRWb8IAFrymDuMox29+DSxm8TVZzVYH6DaJmrffFLKek7p
	 gzgVUrDk3hvC//Lw8qH4HNSANRZ654WhnpY01SBHbx/5gEPHO1sLsDhCb9KxF7ph7yfUV
	 JnVx2WGsvz7K8b7fxZfhlS/FEajdqp4czIIn9taJ3Y8uiguSsg/lyXWILY+UmkvdglwCB
	 ijkWR+GdFO7Y1ReQAGzSVedpJVxHjLUaTd+St6ajmzbhkUpZunvy/klCz/TeLE6kz8txk
	 nrTTF3IZ/BTJFE9/kozhRans38lpXEcE658JmBWvukYhK04Pa4T3332CBvcCP7zholw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CLIENT-IP:X-CLIENT-HOSTNAME:X-VADE-SPAMSTATE:X-VADE-SPAMCAUSE:
	 X-DCC--Metrics:X-purgate-type:X-purgate-Ad:X-purgate:X-purgate:
	 X-purgate-size:X-purgate-ID;
	bh=L4E3me4WBUwEMWAxRsVnjzu3/rQg+qq4KtJvThGfdhY=;
	b=pc4Epm6g1dLeIriKR+dfc9KbVdnZr3Hy4qARiZlZkhiVgkcfxY8Dhd9vro/0tMQReRP4
	 9YVdEw2ghJG4HYg9z+54YNAhLqs6GrXkwbq6QcsuJ7yMfmjiCqMJwr+XOASGhxIyVKJsH
	 QUw6Bpz+9kxz8lnzNc8jshV9+4PtK74/Ej4xEt4i/Z7F46UNKeddoOayuVzr3MccZ4IxJ
	 Zhhc14rD/i69gf24DT+acbViAvqZo6fmY8fmG38Wk3kIlHaTRLi3xS9qIc2LYwE5nRoqu
	 CD8pYSMJk1OD+3Li7uIRcagFHXp1QMPnmrvlmDGNfb1K98U5OZRyy+jKgeZ6ySDKH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vanilla.pl;
	spf=pass smtp.mailfrom=vanilla.pl;
	dkim=pass header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=kdEJRfcS;
	arc=none smtp.remote-ip=46.242.233.76
Received: from cloudserver3328023-3328054.online.pro (cloudserver3328023-3328054.online.pro [46.242.233.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713E5606A31F;
	Wed, 30 Dec 2026 00:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=kdEJRfcS
Received: from op-sv042.home.net.pl (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.mx (Postfix) with ESMTPS id 879D9260A52;
	Wed, 30 Dec 2026 01:44:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=vanilla.pl; s=dkim;
	t=1798591471; bh=rtvv7VaIapU19D9zu/zsiqIKNsoE+ls+lNu0vfe9f+g=;
	h=From:To:Cc:Subject:Date;
	b=kdEJRfcSuy34sa12lQDpdmxwZ10pGfxBU9ss6f7+dFqSbLb/UDumbx2RLWRsnVIIi
	 cUjegBf4GFHQlJv26oNEK1ya2fKaQSVVaoIU0QyjH5bEe+KDPSWpJglHj/hjiWBlM+
	 ur3Jmo6qENCe9/oUvyTyeHcAAtgojjsWwZAoKg2r4q6VzQ3uxDgNe7P1WCcnLoYwx9
	 4eeFxYoW0N8E0aFOkktZOfiBznUyLG56pwcgbEq5e3f5Wwv4IpCjUuwYSRXHeLEb8a
	 5689A2AgrieW3AbF7h8/EB68ehGLOnQ6Q/hHnX2vragzf3WT9SrR2e8sBAwMHkCLOi
	 FRrQFCvqKHg6A==
Received: from pandora.vanilla.pl (77-236-26-111.static.play.pl [77.236.26.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by cloudserver3328023-3328054.online.pro (Postfix) with ESMTPSA id 834DF260A43;
	Wed, 30 Dec 2026 01:44:30 +0100 (CET)
From: Marek Figielski <marek@vanilla.pl>
To: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Reinhard Speyerer <rspmn@arcor.de>
Subject: [PATCH net v2] net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm ID
Date: Wed, 30 Dec 2026 01:43:48 +0100
Message-ID: <20261230004348.3267550-1-marek@vanilla.pl>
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
X-VADE-SPAMCAUSE: dmFkZTEdh6Vh4ZKJhWxdgeu4fqbtZLNm7ch7DW/XiSTlt/cQBol2gy0teWPpuoKkolJAHHTO9czgvGSjCig3a/pftSMJQh2B/GdqSBr9XDP/BUC5K2a9u+oEU5V5bL3Hm+PPkDkLmMq+gOnJUcLQ5AhvJp1AT5RxnI5N0q2r8qtqQyLBe2BnR/wCA4K+pYFYDkNnzzy4hfaOmO4ar/QG2wlFIOvpxudM8BI6FasJAgteI4NTjfN/vbco7K5W/G1sNOGsR7wqkRZI4SgskDVuCJ4+OTVU/jCJ3+JShNxXj2UUt8IL+lA+6YDCPb3Ks40zGzL0FaQahiOZJNqUbE5of2Phj1KojOeYcCF9gTMybsVlTjoPwVU6hKFmCky3Q5NR8qaljf3toxW9V8ge8jaUuYI9tyCgs0t9O+yc/Okea3zwRjVKBu3SXscV4PLGyMLQNzl/7wPQBeGIwusZ9a7twJyaqQJwinH8S0Fp+SgvPArHTdrVd06xIR0h0QBEcJUfLbpLEJ2X0Mw7QGyGLtwhIz6EakP0IofFUbLiacdeVVpPlH56YDAwpghCAahpeTXXd/dzIgesyFp4f/Svhbfu+ZGAjKBTmj0PTwXWVKCqI5o1lNPKHJfhmfXTzxvOTyBguBio9V5RJcj2tXeBbmptnRB2xPJNa/qXOsWDvT0c/QP9sgk5XQ
X-DCC--Metrics: op-sv042.home.net.pl 1024; Body=9 Fuz1=9 Fuz2=9
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 3402
X-purgate-ID: 152494::1798591471-25FFA235-9AEA778A/0/0

Add the ASKEY WWHC050 (Qualcomm MDM9635) LTE module as built into the
ASUS 4G-AC53U router. This variant enumerates with the generic Qualcomm
0x9026 product ID instead of the ASKEY 1690:7588 ID that is already
supported, using this composition:

DIAG + ADB + MODEM + MODEM + RMNET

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
v2:
- Use QMI_FIXED_INTF() instead of QMI_QUIRK_SET_DTR() and drop the
  paragraph about DTR (Jakub). The module reports bcdUSB 2.10, so
  qmi_wwan_bind() sets DTR without the quirk. The failure described in
  v1 was seen on 6.12, which has the same bcdUSB check, with the
  interface bound through a dynamic ID, so DTR was requested there too.
  The quirk cannot have fixed it. The modem was also reset between the
  failing and the working run; the cause is not known.
- Tested on the 4G-AC53U with OpenWrt (6.18.68): interface 6 binds
  through this entry, LTE data works across three boots.
- v1: https://lore.kernel.org/netdev/20261218234326.2473304-1-marek@vanilla.pl/

 drivers/net/usb/qmi_wwan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/usb/qmi_wwan.c b/drivers/net/usb/qmi_wwan.c
index 3ca9088..50e6698 100644
--- a/drivers/net/usb/qmi_wwan.c
+++ b/drivers/net/usb/qmi_wwan.c
@@ -1130,6 +1130,7 @@ static const struct usb_device_id products[] = {
 	{QMI_FIXED_INTF(0x05c6, 0x9022, 2)},
 	{QMI_QUIRK_SET_DTR(0x05c6, 0x9025, 4)},	/* Alcatel-sbell ASB TL131 TDD LTE (China Mobile) */
 	{QMI_FIXED_INTF(0x05c6, 0x9026, 3)},
+	{QMI_FIXED_INTF(0x05c6, 0x9026, 6)},	/* ASKEY WWHC050 (Qualcomm ID) */
 	{QMI_FIXED_INTF(0x05c6, 0x902e, 5)},
 	{QMI_FIXED_INTF(0x05c6, 0x9031, 5)},
 	{QMI_FIXED_INTF(0x05c6, 0x9032, 4)},
-- 
2.53.0

