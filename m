Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887243;
	b=i7Lr8NM2grSPG/8ApEMNeRzDskPeRa7dF08rg9RPXWpUklKEHmVbIQEcfoZRN8OPVNA8
	 2B0RI4pKeWktjMOCDb1riYa6rJqzGbga6eyEc6chgmshwyet2qg82lOk61UXnxXYiFFBj
	 PJfYMPynzgsOhgYAgg/zORz/rtBepwnBysJKKyydbiakT3JW6zUGz0DZ8knHTPcvrlIOZ
	 b+G/RAYNYYrtjPoiwAAo0BBvVoycDuh2SWDvLEAyCmtCKlwnTM9lD7lixjzDQdjKnN+yy
	 7TmoEls+wBk6mUnJUyd76ClWcNlpP6BFIUX7ZXUOM3o3yl0u3G0wn4totGaFJquf/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=00Zk7zLjXxI8unU0msH+jUBRbAKbASYgQkEkiPjrChs=;
	b=CStcHJYdeMkzC0FfsMdAAr5uA9w0qFtIocyWcjs7UBEhE8k6W5s5VEG6LEW5cF3ENQia
	 FbiOLY26jJOkdvY8Lnea5FH5PvypvoGGQZTpfOCJhjnWu/2rWpl0f8LLhVExpBZ1Nc32a
	 TB015ybon97zeZcVr501Gaah1iNWZwvUi0SvI6/8DdeyMlLXHzWyvv1xH1lMCETY90chS
	 lMJXf9LVWHmIwnQGnzrOBuDhiFl66Z80/U48ukWua+5BaQEDFQi3VH3/8Mv2F+akkj7wX
	 twzh7RE3YvrPyhTtbnBNgeD9zs87EfI8AL0D0syOtyzierlaUG0j6Lq1CzbDIWx0EVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVYGbzaP;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A223606A323
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A223606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVYGbzaP
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94961ed97bcso223537085a.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 23:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796887242; x=1797492042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=00Zk7zLjXxI8unU0msH+jUBRbAKbASYgQkEkiPjrChs=;
        b=iVYGbzaP7GNiw2AywOCxEYLapl1Q5Nb15euO2YhlFblBQmaefa6+Epya1WUVb19oJQ
         8htEel1l+BFPwnu8ki945jcHzfMdcb/xMGB2ygZTkZ69ZkU422Vp7HpZWOFcUpIPna2V
         +7HNrNJwAsMXfFcCZdrr/5jvvBduTWZ0p4WcTVx2iRayWmDtGENdo4AKvEkCvnuHXptA
         7DEccmG0iTAvZnlUVXVygfZoKjWOmQa/XYmTbpks4UXJg//9ee6U6LjuYSc+eVHdG0gj
         qZxMScKk5BojXniOg6SSKDgI3DGN9l9IudelOI/sE60ZxuV91PF0y/0oRWFlSKD/w9Ix
         DHhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887242; x=1797492042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00Zk7zLjXxI8unU0msH+jUBRbAKbASYgQkEkiPjrChs=;
        b=stUQr/08bdrpBG1mDB4NBKXq5zZzSldA+5Cv3vudPXpQUDct5YvVJyfnq//PpLLgRP
         KPyOzBXpGcMRANe5C2K8A7qDv8OPq/q3sTYiJNzT7biYYhDgyQk7IFtHSdIZ7BbqBs7f
         Cs6TVDa5YeovKYGPw0swVv+bYidKBb+nqLZi60sUd1+hUu9qYcgm+Wnfbt17zZLW82cN
         eHjQXGizJJSBOOnz6ahEDP4G2XF5lhy3dv19hvdmrHL8MlpLEeE0bgw67ZAHHlu0KpTS
         63AReyF6vB6P39rxWV5zGVMKoZ6tJGQIv3E1Gn3AzjQ3nKfhyEi5poVga8HeQOxOsj81
         q4iw==
X-Forwarded-Encrypted: i=1; AL+hErGV4f/7SrtUX6ztlor/EPuq1FGwtdOpjk+Yi/bwJF8TRNUJYFcxTQ01UguSQf/UAA4o35RQd41SSrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/paICv8UZBRrUbT1trY6jN0uo0p6Av6CdwCtRqWJnWcX7UOnu+
	FgJNE0oMazpkv6oYdNb6z7vse1DtYROgjuGteQiuF9zD1x60SvxuYfIn
X-Gm-Gg: AZFdTZcczfe7X+34/7rwR0/qxCk0ko1ZONTEIHm6cqdEbIIg4g6EVkeo1s8XlQMbb70
	yh7bY4c73LUx5cs6BmUdTaHOqRSNv6p11fSKRyQnT52g/DvYvh7L0lk6rre0Hex7pIGvZzdoT45
	cOrvjVTq4emGZudsNcL/MppYUy5c8YAVw0xV+e6WHNd5/ZYJrlB6/uANH3dNK8lbAd90E9oj97N
	1u3PBoUC397z4LSjksY7ahT8iB+MUAEaLE1qb0O9TOVE+78cqHouPu5NW3IEEqdqK723mW+SBmO
	9ZrnKj9wClp52PQmD6rLT+g4mgKqASoMIXG9WBvntpsJ0u/MPuLEoA9aI8zxKscR97A+QICjT4D
	es2zKTWlq3HW+PjESsRQAO79fATp4S1XP6UId0Hx3wjeTOSpGJcWGQP2zG/jvV5BOMOJUr1masn
	G1SMQvYRbU/IOmL1Qm4PfuNfM6MUT41sogvpZ4/PaAH2mKBp5iOrwHP+g3Gmxx4Lwi0j1miHJBk
	DQqb3PQIJ9RkgXa+dunrv4wftGSL5C2eTsVInoHnlCMfk+I85+PzvCkUhs3wmwgkyhvFUjYB5yH
	xJ5XPwYecvMYWqKqth0CB6djGIKvhdvKFtPoenocRrm8luq5BCRNcSHd1ydoGYRSznA=
X-Received: by 2002:a05:620a:2a02:b0:949:6ece:8ae8 with SMTP id af79cd13be357-94ac2e6c59cmr994679185a.71.1796887242161;
        Wed, 09 Dec 2026 23:20:42 -0800 (PST)
Received: from mango-teamkim.. ([129.170.196.51])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4327f4bsm373406085a.2.2026.12.09.23.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:20:41 -0800 (PST)
From: pip-izony <eeodqql09@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Benson Leung <bleung@chromium.org>,
	"K V, Abhilash" <abhilash.k.v@intel.com>,
	Kyungtae Kim <Kyungtae.Kim@dartmouth.edu>,
	Seungjin Bae <eeodqql09@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: psy: Fix RDO decoding according to the selected PDO
Date: Thu, 10 Dec 2026 02:19:07 -0500
Message-ID: <20261210071905.216986-3-eeodqql09@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Seungjin Bae <eeodqql09@gmail.com>

ucsi_psy_get_voltage_now() and ucsi_psy_get_current_now() decode the RDO
reported by the PPM without checking the type of the PDO that its object
position refers to. ucsi_psy_get_voltage_now() always applies
pdo_fixed_voltage() to the selected PDO, and ucsi_psy_get_current_now()
always uses rdo_op_current(), which assumes the Fixed/Variable RDO format
(B19..10, operating current in 10mA units).

However, the format of an RDO depends on the type of the selected PDO
(USB PD 3.1 Version 1.7, Tables 6-21 to 6-26). For a Battery RDO, B19..10
is the operating power in 250mW units, so current_now reports a power
value as a current. For a PPS RDO, the output voltage is in B20..9 (20mV
units) and the operating current is in B6..0 (50mA units). current_now
therefore reads part of the output voltage field as a current, and
voltage_now applies the Fixed PDO voltage field to the PPS APDO, which
only describes a voltage range.

In addition, ucsi_psy_get_voltage_now() uses the object position to index
con->src_pdos[] without checking it against con->num_pdos, so it can read
an entry that was not filled by GET_PDOS.

Check the object position against con->num_pdos, and decode the RDO
according to the type of the selected PDO. For a PPS contract, report the
output voltage and operating current from the RDO. For a Battery
contract, current_now reports 0, since a Battery RDO does not carry a
current. For Variable and Battery PDOs, voltage_now keeps reporting the
minimum voltage of the PDO, which is the value it already returned, and
current_now keeps the previous behavior when the PDO is not known.

Fixes: 992a60ed0d5e ("usb: typec: ucsi: register with power_supply class")
Assisted-by: LLM
Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>
---
 I found this by static analysis and have not observed it on hardware.

 drivers/usb/typec/ucsi/psy.c | 54 +++++++++++++++++++++++++++++++++---
 1 file changed, 50 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/psy.c b/drivers/usb/typec/ucsi/psy.c
index c8ebab8ba7e7..065921c3604c 100644
--- a/drivers/usb/typec/ucsi/psy.c
+++ b/drivers/usb/typec/ucsi/psy.c
@@ -149,11 +149,31 @@ static int ucsi_psy_get_voltage_now(struct ucsi_connector *con,
 	switch (UCSI_CONSTAT(con, PWR_OPMODE)) {
 	case UCSI_CONSTAT_PWR_OPMODE_PD:
 		index = rdo_index(con->rdo);
-		if (index > 0) {
-			pdo = con->src_pdos[index - 1];
+		if (!index || index > con->num_pdos) {
+			val->intval = 0;
+			break;
+		}
+
+		pdo = con->src_pdos[index - 1];
+		switch (pdo_type(pdo)) {
+		case PDO_TYPE_FIXED:
 			val->intval = pdo_fixed_voltage(pdo) * 1000;
-		} else {
+			break;
+		case PDO_TYPE_VAR:
+		case PDO_TYPE_BATT:
+			val->intval = pdo_min_voltage(pdo) * 1000;
+			break;
+		case PDO_TYPE_APDO:
+			if (pdo_apdo_type(pdo) == APDO_TYPE_PPS) {
+				val->intval = ((con->rdo >> RDO_PROG_VOLT_SHIFT) &
+						RDO_PROG_VOLT_MASK) *
+						RDO_PROG_VOLT_MV_STEP * 1000;
+				break;
+			}
+			fallthrough;
+		default:
 			val->intval = 0;
+			break;
 		}
 		break;
 	case UCSI_CONSTAT_PWR_OPMODE_TYPEC3_0:
@@ -212,6 +232,9 @@ static int ucsi_psy_get_current_max(struct ucsi_connector *con,
 static int ucsi_psy_get_current_now(struct ucsi_connector *con,
 				    union power_supply_propval *val)
 {
+	int index;
+	u32 pdo;
+
 	if (!UCSI_CONSTAT(con, CONNECTED)) {
 		val->intval = 0;
 		return 0;
@@ -219,7 +242,30 @@ static int ucsi_psy_get_current_now(struct ucsi_connector *con,
 
 	switch (UCSI_CONSTAT(con, PWR_OPMODE)) {
 	case UCSI_CONSTAT_PWR_OPMODE_PD:
-		val->intval = rdo_op_current(con->rdo) * 1000;
+		index = rdo_index(con->rdo);
+		if (!index || index > con->num_pdos) {
+			val->intval = rdo_op_current(con->rdo) * 1000;
+			break;
+		}
+
+		pdo = con->src_pdos[index - 1];
+		switch (pdo_type(pdo)) {
+		case PDO_TYPE_FIXED:
+		case PDO_TYPE_VAR:
+			val->intval = rdo_op_current(con->rdo) * 1000;
+			break;
+		case PDO_TYPE_APDO:
+			if (pdo_apdo_type(pdo) == APDO_TYPE_PPS) {
+				val->intval = ((con->rdo >> RDO_PROG_CURR_SHIFT) &
+						RDO_PROG_CURR_MASK) *
+						RDO_PROG_CURR_MA_STEP * 1000;
+				break;
+			}
+			fallthrough;
+		default:
+			val->intval = 0;
+			break;
+		}
 		break;
 	case UCSI_CONSTAT_PWR_OPMODE_TYPEC1_5:
 		val->intval = UCSI_TYPEC_1_5_CURRENT * 1000;
-- 
2.43.0

