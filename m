Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.47.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813786;
	b=iBl0gkyjtOM+LS8Xw8PFn75f7KdWV/Hz0WWK5HRk/oCfx4YrLiy48mXgqR+1oyr/UQmm
	 Zzwr1mZYsUY3Q2987HKPH0PXeGidG5p12nk4KuwigrJBYpMRhiCt3V1UDCMaNgrKL2shD
	 19NcgSkXYYwDvPFid2CgHvvIEEaOugddjo8fc0jM46OC2Oc1oNaBx2ulNMzuLp5pK5BQ0
	 WmlNZJ6CnII0Ba4lVAFmjkOmjDiUL9Wh9DEfN26OR5Ch5djxgkn24czqeXSFtE02mraPa
	 6Xy5SK3Ggc9qTnrTKDTNeQH2ACdjAIFssGs2RBR9fKPjBjQHyNrr4lVDJxuKladi3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813786;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=sYIKN95LkbvdMlRAP1LOp33lIQyOh40afm5gwnlq8Kk=;
	b=zh1m2hDk+JMO6jUrrO7O1IzXzeYpnKhDFp21AYkp/p1WbiLgfIceVPdhmYettK3Eu4tr
	 fTbuPULpYYLwUC/my4fuaATYkVxW3pGyeS4ZFJKxTy9ip53aOuXvCNCSquU135S2h4Da2
	 Jn8R9kow8g9cFnq9BJQxBr56menP0mOPkGagJpeyM0TPs5EJXYfpcyckQtvWqi1bboKlP
	 IFdsETH8jph0yyMyqIJxexOCnTJ+P3d2l8RELQurWIqczVJcZ67UmN5oAkA1Ji7eZrfSP
	 4xIBCR3/2lPiez1JJZqRLs77aKQoHOGCO+TdjknyBC49Fdo2lvUemeOvEnUyi4VFqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-pet-hotel.jp;
	spf=pass smtp.mailfrom=blh4s.31238.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=nxaPal3b;
	arc=none smtp.remote-ip=49.212.47.32
Received: from blh4s.31238.manager.combzmail.jp (blh4s.31238.manager.combzmail.jp [49.212.47.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480B9606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 00:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-pet-hotel.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.31238.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=nxaPal3b
Received: by blh4s.31238.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jszxs0tpYz1J; Mon, 21 Dec 2026 00:42:57 +0000 (UTC)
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
 q=dns/txt; s=tps-dkim; t=1797813113; x=1797841913;
 bh=sYIKN95LkbvdMlRAP1LOp33lIQyOh40afm5gwnlq8Kk=;
 b=nxaPal3bVu35wS6mtM+lepS0uKp2xbvwl5KCl85z8SSo9ZaEWDNPuu5SgLXy3FquJCazZ1BZy
 OqrMAGRWkn2U6jrcivuzVQEdk/Xnh5NOQxf+7EKF/WWiuujx9G48sGzrJC6354GS2YKyA/SuL6Q
 qrGi3LkyUrqICDF0gdNCan1A8qoEZ3cfNaMqq15fvfSPWFEiRrjiD4HRu9rzPkobLrUn3rMkLLy
 yKXovc70HJ6dPrrbrz1RSHGTysR0K1q7JUc15hGeKvpKr9ffCBr9XYNvCMFGQe5MO153Cq3wgKn
 VDfsQQSsC4iVSeI8W8RoCbWqB9HhpJnRxKYDx3rC9jBg==
Content-Transfer-Encoding: base64
X-Listid: Publication-c11400479e264b67934fc94c1b8f5494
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
From: =?UTF-8?B?5pel5pys44Oa44OD44OI44Ob44OG44Or5Y2U5Lya?=
 <info@j-pet-hotel.jp>
To: linux-usb@vger.kernel.org
Subject: =?UTF-8?B?44Oa44OD44OI44Ob44OG44Or44Gu5paw6KaP44Kq?=
 =?UTF-8?B?44O844OK44O85Yuf6ZuG?=
Message-ID: <2C7lxzwpQGhd54Z7bpU4uo-1797813091777@j-pet-hotel.jp>
Date: Mon, 21 Dec 2026 00:31:31 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgArjgIDlnLDln5/jgafmhJvniqzjgpLlronlv4PjgZfjgabpoJDjgZHjgonjgozjgosK
44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw5LqL5qWt44KS5aeL44KB44G+
44Gb44KT44GL44CCCuOAgArjgIAK44CA4pag44CA44OV44Op44Oz44OB44Oj44Kk44K644K344K5
44OG44Og6Kqs5piO5Lya44CA4pagCuOAgArjgIDjgIDjgIDmhJvniqzlrrbjga7jgqrjg7zjg4rj
g7zlpJrmlbDvvIEK44CA44CA44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw
44K144Ot44OzIOKAnE9ORSBMVUtF4oCdCuOAgOOAgOOAgOKAu+e1jOmok+OChOizh+agvOOBjOeE
oeOBj+OBpuOCguWni+OCgeOCieOCjOOBvuOBmQrjgIAK44CA4pag44CA6ZaL5YKs5pa55byPCuOA
gOOAgOOAgOOCquODs+ODqeOCpOODs++8iOeUs+i+vOW+jOOBq+WPguWKoOaWueazleOCkuOBlOah
iOWGhe+8iQrjgIAK44CA4pag44CA5pel56iLCuOAgOOAgOOAgDEy5pyIMjHml6XvvIjmsLTvvIkx
MzowMC0xNDowMArjgIDjgIDjgIAxMuaciDIy5pel77yI5rC077yJMTE6MDAtMTM6MDAKCuOAgOKW
oOOAgOWumuWToQrjgIDjgIDjgIDlkITlm54g6ZmQ5a6aNeWQjQrjgIAK44CA4pag44CA44GU6KaW
6IG044O76Kmz57Sw44Gv44GT44Gh44KJCuOAgOOAgOOAgGh0dHBzOi8vb25lbHVrZS1mYy13ZWJp
bmFyLmpwL2xwLwrjgIAK44CACuOAgOOBiuS4luipseOBq+OBquOCiuOBvuOBmeOAggrjgIAK44CA
44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw44K144Ot44Oz44GuCuOAgOODleOD
qeODgeODo+OCpOOCuuiqrOaYjuS8muOBruOBlOahiOWGheOBp+OBlOOBluOBhOOBvuOBmeOAggoK
44CA44Oa44OD44OI44Ob44OG44Or44Go44OI44Oq44Of44Oz44Kw44K144O844OT44K544KS5o+Q
5L6b44GZ44KLCuOAgE9ORSBMVUtF77yI44Ov44Oz44Or44O844Kv77yJCuOAgArjgIDjg6/jg7Pj
gaHjgoPjgpPjgYzlpb3jgY3jgZnjgY7jgovlibXmpa3ogIXjgYwK44CA44Oa44OD44OI44Ob44OG
44Or44Gr6aCQ44GR44Gf44Go44GN44Gr5oSf44GY44GfCuOAgOS4jeWuieOChOaAneOBo+OBn+OB
k+OBqOOCkuaWveioreOBpeOBj+OCiuOBq+a0u+OBi+OBl+OBpuOBhOOBvuOBmeOAggrjgIAK44CA
CuOAgOS+i+OBiOOBsOODr+ODs+OBoeOCg+OCk+OBjOaziuOBvuOCi+OBqOOBjeOBq+OAgeWwkeOB
l+OBp+OCggrjgIDluoPjgY/jgIHlv4PlnLDjgojjgY/pgY7jgZTjgZfjgabmrLLjgZfjgYTjgajj
gYTjgYbmgJ3jgYTjgYvjgokK44CA6YmE44Gu44Ky44O844K444Gn44Gv44Gq44GP44Kq44O844OA
44O844Gn6IG35Lq644GV44KT44GrCuOAgOOAjOOBiumDqOWxi+OAjeOCkuS9nOOBo+OBpuOBhOOB
n+OBoOOBhOOBpuOBhOOBvuOBmeOAggrjgIAK44CA44Gd44GG44GX44Gf5oSb54qs5a6255uu57ea
44Gu44GN44KB57Sw44GL44GE44K144O844OT44K544GM5pSv5oyB44GV44KMCuOAgOWIqeeUqOOB
l+OBn+aWueOBr+mrmOOBhOeiuueOh+OBp+ODquODlOODvOODiOOBl+OBpuOBj+OCjOOBvuOBmeOA
ggrjgIAK44CACuOAgOaXpeacrOOBp+OBr+OBhOOBvuOChOOAjDjkuJbluK/jgasx5LiW5biv44CN
44GM44Oa44OD44OI44KS6aO844GG44G+44Gn44GrCuOAgOWil+OBiOOBpuOBjeOBvuOBl+OBn+OB
jOOAgeODmuODg+ODiOODm+ODhuODq+OBr+OBvuOBoOOBvuOBoOW6l+iIl+aVsOOBjArjgIDotrPj
gorjgabjgYTjgarjgYTjgZ/jgoHjgIHku4rlvozjgoLmiJDplbfjgYzmnJ/lvoXjgafjgY3jgb7j
gZnjgIIK44CACuOAgArjgIDjgZPjgZPjgb7jgafjgZPjga7mlofnq6DjgpLoqq3jgb7jgozjgZ/j
gajjgYTjgYbjgZPjgajjga/jgIEK44CA44GC44Gq44Gf44KC44Ov44Oz44Gh44KD44KT44GM5aSn
5aW944GN44Gq44Gu44Gn44Gv44Gq44GE44Gn44GX44KH44GG44GL44CCCuOAgArjgIDjg6/jg7Pj
g6vjg7zjgq/jga5GQ+OCquODvOODiuODvOanmOOCguaEm+eKrOWutuOBjOWkmuOBj+OAgeS4reOB
q+OBrwrjgIDjgZToh6rouqvjgYzliKnnlKjogIXjgaDjgaPjgZ/jgIHjgajjgYTjgYbmlrnjgoLj
gYTjgonjgaPjgZfjgoPjgYTjgb7jgZnjgIIK44CACuOAgOiqrOaYjuS8muOBq+OBpuips+OBl+OB
hOODk+OCuOODjeOCueODouODh+ODq+OCkuOBiuS8neOBiOOBl+OBvuOBmeOBruOBp+OAgQrjgIDm
lrDopo/kuovmpa3jgpLmjqLjgZfjgabjgYTjgovmhJvniqzlrrbjga7ntYzllrbogIXmp5jjga8K
44CA44GT44Gu5qmf5Lya44Gr44Gc44Gy44GU5Y+C5Yqg44GP44Gg44GV44GE44CCCuOAgArjgIDl
nLDln5/jga7jg5rjg4Pjg4jjg6njgqTjg5XjgpLosYrjgYvjgavjgZfjgIHmhJvniqzjgYzlronl
v4PjgZfjgaYK44CA6YGO44GU44Gb44KL56m66ZaT44KS5LiA57eS44Gr44Gk44GP44Gj44Gm44GE
44GN44G+44GX44KH44GG44CCCuOAgArjgIAK44CA4pag44CA44OV44Op44Oz44OB44Oj44Kk44K6
44K344K544OG44Og6Kqs5piO5Lya44CA4pagCuOAgArjgIDjgIDjgIDmhJvniqzlrrbjga7jgqrj
g7zjg4rjg7zlpJrmlbDvvIEK44CA44CA44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of
44Oz44Kw44K144Ot44OzCuOAgOOAgOOAgOKAnE9ORSBMVUtF77yI44Ov44Oz44Or44O844Kv77yJ
4oCdCuOAgArjgIDilqDjgIDjgZToppbogbTjga/jgZPjgaHjgokK44CA44CA44CAaHR0cHM6Ly9v
bmVsdWtlLWZjLXdlYmluYXIuanAvbHAvCuOAgAoqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgrmnKzjg6Hjg7zjg6vj
ga7jgZTkuI3opoHjgarmlrnjgavjga/lpKflpInjgZTov7fmg5HjgpLjgYrjgYvjgZHjgYTjgZ/j
gZfjgb7jgZfjgZ/jgIIK44GK5omL5pWw44GK5o6b44GR44GX44G+44GZ44GM44CB44Oh44O844Or
5LiN6KaB44Gu44GK5omL57aa44GN44GvCuS4i+iomFVSTOOCiOOCiuOBiumhmOOBhOOBhOOBn+OB
l+OBvuOBmeOAggo844Oh44O844Or5YGc5q2i44OV44Kp44O844OgPgrjgIBodHRwczovL29uZWx1
a2UtZmMtd2ViaW5hci5qcC9tYWlsLwoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgrml6XmnKzjg5rjg4Pjg4jjg5vj
g4bjg6vljZTkvJrmoKrlvI/kvJrnpL4K5oSb55+l55yM5ZCN5Y+k5bGL5biC5Y2D56iu5Yy65YaF
5bGxM+S4geebrjktMjMgM0YKVEVMOjA1Mi03ODQtODQxNgoqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgo=
