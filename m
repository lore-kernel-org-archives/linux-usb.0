Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=176.34.35.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256606;
	b=r4Szts4GlJYLg56hPb2EOg0o39kIoPofZwLtTKqEPIjWZLyPFXS8hXDVPVWdukrD8Nms
	 3pXyfIKJr0BDCQLQ1EaHdjioc/XsA9A8A1PG3r3Zh1OtpCIm1XmI9bG8I+r97fHwAZrbB
	 u0yN8bf1PlhyyCa29YkIXkGhyBmO8cBwqyIBcEsbbSBt/C882d70TQNskGtE1b+y0oMm0
	 mtlqdmIUCeSAvRXSbEXTt4KHSc/DNjxk5YGo9A8nrOLc5C76/K9iFaHj/azAM4dKyKrVO
	 3WM7YnqM8vLhCyOkF4PBgXkvSc0//mD1Qlso3PImTwBEZXpTvX3RPNN2G/kcuLMyAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256606;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
	b=EKvfIzaJnqLUSxtQBDPETN9YxuPGD/lYXdidKDQiiiNB3l/Kk5Tv/5HDfrF595hf9mxc
	 9lcHQjt+p21AGm1duIjXu4aZtDL9K/CW4PMhJrjGydbBCFjtitU9Vbji/f8Kn6IVQeJut
	 ees0zTwGiL48JaqMWr50dbs2W4gRWIaPksunkGDPOTYRXOl5TtCz285mQfu1Gxz27z6JQ
	 einZTDulKfYR2XI89X9YVPVWxlrnp2gf7extIwggIv4P8nLkGThIuohORPDOv6LAxsOPE
	 u/2cVMaBvryN7pnxnFeRUUD2oA1bpb7nmk9kJLZafiwJ+jlnHxRdxLyCNpCZSh29Hew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fc-seminar-online.jp;
	spf=pass smtp.mailfrom=blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=vB0Crl0A;
	arc=none smtp.remote-ip=176.34.35.251
Received: from blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net (blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net [176.34.35.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685B2606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 00:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fc-seminar-online.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=vB0Crl0A
Received: by blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net (ESMTPstandard, from userid 0)
	id 4jfw456Npgz29; Thu,  3 Dec 2026 00:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796256313; x=1796285113;
 bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
 b=vB0Crl0AG3cFgINhty29tZDzRM5ZutfPvI4YVyClwWxCy5kO9RLvEkam/Q+hlObkHRv2xvKVm
 Er35TklQFvOrJivZ5XCyPyj46EkiDBIeob7V+0Reu3yW6u3BdP+E89dJwuSA4VoDzEMMU7J2bRs
 yFSED9YAIpDGE+W89IGes6rQxD7rZGO0Kq4TWuNjMhbdgboUH7Amgz7CSAsE9iflIliAUAmaCN0
 IH/1pawjg3tKOnIOg2eRWH32zaEhYzmCddB04rUVAKdlX/QoMZS2Q/mY3IzbMzScJkmIZ3v4d06
 JTvs6v059xaZkf7nijR2CsynwpgtIP1vDRsjb9p/szdg==
Content-Transfer-Encoding: base64
X-Listid: Publication-36896253b911413c89e97f1659583260
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 53bude27dn437eaa70628e1b0ea2c39c7f0x26c4f92cb310ib44efbbl-9c32070b281c
From: =?UTF-8?B?5bCx5Yq056e76KGM5pSv5o+05LqL5qWtIOiqrA==?=
 =?UTF-8?B?5piO5Lya?= <info@fc-seminar-online.jp>
To: linux-usb@vger.kernel.org
Subject: =?UTF-8?B?6Zqc5a6z6ICF44Gu5bCx5Yq044KS5pSv5o+044CC?=
 =?UTF-8?B?5paw6KaP6ZaL5qWt44OR44O844OI44OK44O85Yuf?= =?UTF-8?B?6ZuG?=
Message-ID: <1cUWVfWde5uDHEI476ewMk-1796256191178@fc-seminar-online.jp>
Date: Thu, 03 Dec 2026 00:03:11 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOW6leWgheOBhOekvuS8mumcgOimgeOBqOOAgeWFrOeahOe1puS7mOOBq+WfuuOBpeOB
jwrjgIDlronlrprnmoTlj47nm4rjg6Ljg4fjg6vjgpLjgoLjgaQK44CACuOAgOWOmuWKtOecgeio
seiqjeWPryDjgIzlsLHlirTnp7vooYzmlK/mj7TjgI3kuovmpa3jga4K44CA5paw6KaP6ZaL5qWt
44OR44O844OI44OK44O844KS5Yuf6ZuG44GX44Gm44GE44G+44GZ44CCCuOAgArjgIAK44CA4peH
77yR44Ko44Oq44Ki77yR5LyB5qWt5qeY6ZmQ5a6a44Gu44Ko44Oq44Ki44OR44O844OI44OK44O8
5Yi244Go44Gq44KK44G+44GZ4peHCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gJzli5/pm4bjgqjjg6rjgqLjgJwK44CA44CA44CA5YyX5rW36YGT77yP6Z2S5qOu55yM77yP5bKp
5omL55yM77yP5a6u5Z+O55yM77yP56eL55Sw55yM77yP5bGx5b2i55yM77yP56aP5bO255yMCuOA
gOOAgOOAgOiMqOWfjuecjO+8j+agg+acqOecjO+8j+e+pOmmrOecjO+8j+WfvOeOieecjO+8j+WN
g+iRieecjO+8j+adseS6rOmDve+8j+elnuWliOW3nQoK44CA44CA44CA5paw5r2f55yM77yP5a+M
5bGx55yM77yP55+z5bed55yM77yP56aP5LqV55yM77yP5bGx5qKo55yM77yP6ZW36YeO55yM77yP
6Z2Z5bKh55yM77yP5oSb55+l55yMCgrjgIDjgIDjgIDkuInph43nnIzvvI/mu4vos4DnnIzvvI/k
uqzpg73lupzvvI/lpKfpmKrlupzvvI/lhbXluqvnnIzvvI/lkozmrYzlsbEK44CA44CA44CA6bOl
5Y+W55yM77yP5bO25qC555yM77yP5bKh5bGx55yM77yP5bqD5bO255yM77yP5bGx5Y+j55yMCgrj
gIDjgIDjgIDlvrPls7bnnIzvvI/pppnlt53nnIzvvI/mhJvlqpvnnIzvvI/pq5jnn6XnnIwK44CA
44CA44CA56aP5bKh55yM77yP5L2Q6LOA55yM77yP6ZW35bSO55yM77yP54aK5pys55yM77yP5aSn
5YiG55yM77yP5a6u5bSO55yM77yP6bm/5YWQ5bO277yP5rKW57iE55yMCuOAgArilI/ilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIEK4pSDIOWOmuWKtOecgeioseiqjeWPr+S6i+alreOAgO+8oDEy
LzExKOmHkSkgWm9vbemWi+WCrArilJfilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK44CACuOA
gOOAgOOAgOOAgOOAgCAgICDiiJLjgIDvvJHjgqjjg6rjgqLvvJHkvIHmpa0g6ZmQ5a6a44CA4oiS
CuOAgArjgIDjgIDjgIDjgIDjgIDjgIDlpKfkurrjga7nmbrpgZTpmpzlrrPjga7lg43jgY/jgpLm
lK/mj7TjgZnjgosK44CAIOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAjOODh+OCo+ODvOOCreOD
o+ODquOCoiBJVOOCqOOCreOCueODkeODvOODiOOAjQrjgIAK44CA44CA44CA44CA44CA44CAIOaW
sOimj+mWi+alreODkeODvOODiOODiuODvOWLn+mbhuiqrOaYjuS8mgrjgIDjgIDjgIDjgIDjgIBo
dHRwczovL2RlY29ib2NvLWZjLmpwL2RjYXJlZXItaXQvCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gIAg44CA44CA4oCVIOaPkOS+myDigJUK44CA44CA44CA44CA44CA44CAIOOAgOODh+OCs+ODnOOC
s+ODmeODvOOCueagquW8j+S8muekvgrjgIAKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQrjgIAK44CACuOAgOOBhOOBpOOCguOBiuS4luip
seOBq+OBquOCiuOBvuOBmeOAggrjgIDjgIAK44CA5Y6a5Yq055yB6KqN5Y+v44Gu44CM5bCx5Yq0
56e76KGM5pSv5o+05LqL5qWt44CN44GuCuOAgOaWsOimj+mWi+alreODkeODvOODiOODiuODvOOC
kuWLn+mbhuOBmeOCiwrjgIAK44CA44Kq44Oz44Op44Kk44Oz6Kqs5piO5Lya44Gu44GU5qGI5YaF
44Gr44Gk44GN44GU6YCj57Wh5beu44GX5LiK44GS44G+44GX44Gf44CCCuOAgArjgIAK44CA5pys
5LqL5qWt44Gv44CB5YWs55qE57Wm5LuY44Gr5Z+644Gl44GP5a6J5a6a55qE44Gq5Y+O55uK44Oi
44OH44Or44GoCuOAgOekvuS8mumcgOimgeOBruaLoeWkp+OBqOWItuW6puOBruaUr+OBiOOBq+OC
iOOCiuOAgQrjgIDmma/msJflpInli5Xjga7lvbHpn7/jgpLlj5fjgZHjgavjgY/jgYTjgajjgZXj
gozjgabjgYTjgb7jgZnjgIIK44CACuOAgArjgIDnibnliKXjgarmpa3nlYzntYzpqJPjga/kuI3o
poHjgafjgIHmnKrntYzpqJPjgYvjgonjgafjgoLlronlv4PjgZfjgaYK44CA44K544K/44O844OI
44GE44Gf44Gg44GR44KL44K144Od44O844OI5L2T5Yi244KS44GU55So5oSP44GX44Gm44GK44KK
44G+44GZ44CCCgrjgIDoqbPntLDjga/jgZPjgaHjgonvvJ7jgIBodHRwczovL2RlY29ib2NvLWZj
LmpwL2RjYXJlZXItaXQvCuOAgArjgIAK44CA5Lit6ZW35pyf44Gn6IWw44KS5o2u44GI44Gm5Y+W
44KK57WE44KB44KL44CB5paw44Gf44Gq44OT44K444ON44K544KS44GK5o6i44GX44Gu5pa544Gv
CuOAgOOBnOOBsuOBk+OBruapn+S8muOBq+OCquODs+ODqeOCpOODs+iqrOaYjuS8muOCkuOBlOim
luiBtOOBj+OBoOOBleOBhOOAggrjgIAK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSBCuOAgOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAgEZD6Kqs5piO5Lya5LqL5YuZ5bGACuOA
gOmbu+ipse+8mjAxMjAtODg5LTg1OQrjgIDkvY/miYDvvJrmnbHkuqzpg73kuK3lpK7ljLrpioDl
uqc3LTEzLTYK4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCVCuOAgOacrOODoeOD
vOODq+OBruOBlOS4jeimgeOBquaWueOBq+OBr+Wkp+WkieOBlOi/t+aDkeOCkuOBiuOBi+OBkeOB
hOOBn+OBl+OBvuOBl+OBn+OAggrjgIDkuIvoqJjjgqLjg4njg6zjgrnjgojjgorjgIHjgYrmiYvn
tprjgY3jgpLjgYrpoZjjgYTjgYTjgZ/jgZfjgb7jgZnjgIIK44CA4pSX44CAaHR0cHM6Ly9kZWNv
Ym9jby1mYy5qcC9tYWlsLwrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK
